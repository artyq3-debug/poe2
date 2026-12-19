# Traspaso: punto de partida para el chat nuevo

Este proyecto se empezó en dos chats a la vez. Este documento los une. **El chat nuevo debe leer, en este orden:**
`HANDOFF.md` → `PLAN.md` (incluida la sección "Estado") → `research/tierlists-1.0.md` → `README.md`.

## Qué quiere Hugo (requisitos, en sus palabras resumidas)
- Calcular por sí mismo, sin fiarse de las tier lists ni de las webs, **cuál es la mejor build** de PoE2 1.0.
- **Probar absolutamente todo con todo**: todas las clases y clases de ascensión, el árbol de talentos,
  todas las habilidades y soportes, y **todos los objetos únicos** que puedan potenciar una build.
- Encontrar **builds escondidas** que nadie juega: muchas builds son buenas por la combinación de un objeto
  concreto con un talento concreto. Que una clase de ascensión no la juegue nadie **no** significa que sea mala.
- Las tier lists se usan **solo como ideas** para combinar, nunca como guía ni como límite.
- Métricas: **DPS total**, **daño × defensa** y **daño por precio del equipo**.
- Todo se guarda en este repo. Trabajar en **un solo chat**.

## Decisiones de método ya acordadas
- **Decisiones vs condiciones.** Árbol, ascensión, gemas, únicos y equipo se optimizan. Las condiciones de
  combate (estado del enemigo, cargas, minions vivos, retraso de trampas/tótems) **no** se optimizan: se
  evalúan como escenarios (jefe pinnacle, mapeo, peor caso). Si no, el buscador "hace trampa".
- **Qué se enumera entero:** clase de ascensión × habilidad principal; cada único en cada candidato;
  pares de piezas clave (único × keystone, único × nodo de ascensión, keystone × nodo de ascensión).
- **Qué se busca con heurística:** el árbol punto por punto (más de 10^150 combinaciones) y los mods de
  equipo raro → algoritmo genético con cruce + greedy, partiendo de semillas variadas.
- **Sinergias:** interacción = f(A+B) − f(A) − f(B) + f(base); una interacción alta y positiva = combo oculto.
- **Límite honesto:** solo se encuentra lo que PoB2 sabe calcular. Cualquier resultado "rotísimo" se revisa
  a mano porque puede ser un bug de PoB o un mod no soportado.
- Siempre decir qué cubre cada número (exhaustivo o heurístico, qué escenario).

## Estado del código
- `setup.sh`: PoB2 v0.26.0 + LuaJIT + luautf8 en `vendor/` (no se sube).
- `engine/eval.lua`: evaluación en lote con config fija (`POE2_CONFIG=reset`). Ya corregido el fallo de `arg`.
- `ranking/`: ingesta de códigos PoB, evaluación paralela con caché, precios de únicos (API de economía
  de poe.ninja), agregado por ascensión y gráfica. Tests en `tests/`.
- `research/tierlists-1.0.md`: patrones comunes de las tier lists y discrepancias (Ritualist, Stormweaver,
  Warbringer, Acolyte, Gemling) como hipótesis a probar en todas las clases de ascensión.
- PoB2 v0.26.0 tiene 27 ascensiones (incluida Abyssal Lich).
- Cómputo medido: ~29 ms por recálculo de build vacía; la carga de PoB son ~3 s por proceso.
  Para la búsqueda completa hará falta una VM con muchos núcleos (Hugo trabaja con Azure y AWS).

## Bloqueos conocidos
- poe.ninja: solo los endpoints de economía son públicos; los de builds/personajes no se permiten a terceros.
  Las builds del ranking se meten a mano (códigos PoB, pobb.in, poe2db.tw).
- Dominios a permitir en Claude (Capabilities): `poe.ninja`, `pobb.in`, `pathofexile.com`, `poe2db.tw`.

- `optimizer/`: fase 1 (cribado) **terminada**; ver "Resultado del cribado" en `PLAN.md` y `results/screen/ranking.md`.
- `.github/workflows/screen.yml`: reparte el cribado en 20 máquinas de GitHub Actions (repo público = gratis) y sube
  los resultados solo. Se lanza desde la pestaña Actions o cambiando `optimizer/screen.trigger`. Desde Claude no se
  puede consultar la API de Actions, pero sí ver el estado con `gh api repos/artyq3-debug/poe2/commits/<sha>/check-runs`.

## Siguiente paso (actualizado 19-12-2026, 22:20)
1. **Precios:** en el chat anterior `poe.ninja` no era accesible (el permiso de Capabilities solo vale en chats nuevos).
   Primero comprobar `curl -s https://poe.ninja/poe2/api/economy/leagues`; si responde, `python3 -m ranking.prices fetch`
   → `results/prices.json` y subirlo. Necesario para "daño por precio" y para los presupuestos de equipo de la fase 2.
2. **Pendientes de revisión a mano:**
   - Habilidades marcadas "cond." (53, lista en `results/screen/condicionadas.json`): limitadas por Gloria, condición
     de uso o consumo de cargas. PoB puede contar su DPS como si se usaran sin parar. Hammer of the Gods está claramente
     inflado (20 de Gloria por golpe). Oil Barrage y Rain of Arrows (top del cribado) también están marcadas:
     comprobar qué supone PoB por defecto sobre las cargas y calcular el ritmo real de uso.
   - EHP fijo de ~208.000 en todas las builds de Blood Mage: buscar la causa en PoB.
   - Detonate Dead: supone siempre un cadáver de monstruo normal; definir un escenario de jefe realista.
3. **Fase 2** (búsqueda profunda), lanzarla en GitHub Actions como el cribado (aquí solo hay 2 núcleos):
   candidatos por ascensión = top 5 por DPS + top 5 por "ventaja" (≈250); equipo raro por presupuesto
   (barato/medio/caro) con mods reales por base; gemas >20 y +niveles; algoritmo genético con cruce sobre árbol,
   soportes y habilidades secundarias (auras, heraldos, maldiciones); métricas DPS, daño × defensa y daño/precio.
4. **Fase 3**: cada único y soporte de linaje × keystones y nodos de ascensión de los mejores candidatos.

Notas: el workflow de precios en Actions se planteó pero no se creó (necesita el sí explícito de Hugo).
Los soportes de linaje están excluidos del cribado (`SCREEN_LINEAGE=1` para incluirlos).

## Reglas de trabajo en el repo
- `git pull --rebase` antes de cada push.
- Commits pequeños y en español.
