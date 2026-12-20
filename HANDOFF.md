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

## Hecho el 19-12-2026 (noche, chat nuevo)
- **Precios:** desde Claude poe.ninja da 403 (proxy). Se descargan con `.github/workflows/prices.yml` (a mano, al
  cambiar `ranking/prices.trigger` o cada lunes) → `results/prices.json` (489 únicos, liga Conquerors of Wraeclast, en divines).
  Corregido: la API pide el `id` de la liga, no el `name`.
- **Revisión a mano** (`optimizer/realistic.py`, `optimizer/screen.lua --inspect`, `optimizer/details.py`):
  - Gloria: PoB no aplica el coste. Un jefe único da 20 de Gloria por evento (Power 20), una vez cada 0,5 s por
    habilidad. Hammer of the Gods (20 de Gloria por aturdimiento fuerte) = un martillo por aturdimiento fuerte del jefe:
    con uno cada 15 s el DPS baja ~2–4× (Titan 191k → 99k; el sangrado largo aguanta parte).
  - Cadáveres: Detonate Dead supone un cadáver de monstruo normal del nivel del enemigo (~33.000 de vida) siempre.
    Escenario medio 0,5 cadáveres/s (pesimista 0 → DPS 0).
  - Rain of Arrows: PoB supone un golpe cada 0,12 s sin parar; con un jefe de 1,5 m cae ~66 % de las flechas, así que
    se mantiene casi entero (pesimista −40 %).
  - Consumo de cargas (Oil Barrage, Rain of Arrows…): la config por defecto tiene 0 cargas → PoB **no** suma su
    bonus. No estaban inflados.
  - EHP de Blood Mage ~208.000: fallo de PoB 0.26 con Grasping Wounds («25 % of Life Loss from Hits is prevented»):
    la simulación nunca mata al personaje y sale el tope. Se corrige calculando el EHP sin ese nodo (~5.000).
  - `details.jsonl.gz`: datos de PoB de las 5.185 filas (usos/s, crítico, proyectiles, tipos de daño, keystones…).
    Reproduce el DPS del cribado en el 96 %; difieren sobre todo habilidades de buff/minion con poco DPS.
- **Informe visual** `results/screen/index.html` (generado por `optimizer/icons.py` + `optimizer/screen_html.py`):
  estilo poe.ninja, retratos de ascensión, iconos de habilidades y keystones/notables de ascensión sacados de los
  datos de PoB2, tooltip con usos/s, crítico, proyectiles, radio y tipos de daño, DPS realista contra jefe.
  GitHub no muestra HTML: se ve como artifact de Claude o descargándolo.
- **Hallazgo de Hugo en poe.ninja:** arriba salen Infernalist/Blood Mage con «Dark Consequences» = explosión de los
  Witchtoads del soporte de linaje **Doedre's Undoing** puesto en una maldición. El cribado no podía verlo (sin linaje
  y sin habilidades creadas por soportes). La fase 2 ya lo cubre (FullDPS del grupo + maldiciones como candidatas).
- **Fase 2** (`optimizer/phase2.lua`, `optimizer/phase2.py`, `optimizer/phase2_report.py`,
  `.github/workflows/phase2.yml`, se lanza cambiando `optimizer/phase2.trigger`): 1.037 trabajos = por ascensión top 5
  DPS jefe + top 5 ventaja (× barato/medio/caro) + 5 maldiciones × 26 ascensiones (medio/caro). Por trabajo, 2 vueltas
  de: raros con mods reales de cada base (3+3, tier según presupuesto, greedy con preselección top-10) → únicos de
  `main.uniqueDB` con precio de poe.ninja y tope por presupuesto → soportes (linaje solo en caro) → árbol (desde cero
  en la última vuelta) → ascensión. Restricciones: resistencias elementales al 75 % y requisitos de atributos.
  Objetivo ln(DPS) + 0,5·ln(Vida+EE); el DPS es el FullDPS del grupo (suma las habilidades que crean los soportes).
  ~50–140 s por trabajo con 1 núcleo. Velocidad: calculador rápido de PoB con `repSlotName/repItem` (sin reconstruir
  la build) y sin EHP salvo al final; ojo: para cambiar objetos no vale el acelerador `requirementsItems`.
  Lanzada el 19-12-2026 a las 22:54.

## Noche del 19-12-2026 (continuación, 23:00–00:15)
- **Precios de soportes de linaje**: endpoint de intercambio `type=LineageSupportGems` → `results/prices.json["lineage"]`
  (86, en divines; p. ej. Doedre's Undoing 0,42, Zerphi's Infamy 7,99). El nombre viene en `items` de la respuesta.
- **Fase 2 v1 (descartada, hash en `results/phase2/STALE`)**: 1.037 builds sin errores, pero el top estaba inflado por
  soportes cuya habilidad solo sale al **morir** un enemigo (Bone Shrapnel, Fiery Death, Impending Doom…): PoB 0.26
  los cuenta como si salieran sin parar (Lich Ravenous Swarm barato: 589k → 17k real). También salía otra vez el EHP de
  Blood Mage inflado (Grasping Wounds).
- **Fase 2 v2** (lanzada 00:05): se restan esas habilidades (`DEATH_SUPPORTS` en `optimizer/phase2.lua`, quedan en el
  campo `excluded`), EHP de Blood Mage corregido, soportes de linaje en todos los presupuestos con su precio (≤ 1 div
  por gema en barato, ≤ 10 en medio, sin tope en caro) y el merge genera `results/phase2/index.html`.
- **Fase 3** (`optimizer/phase3.*`, `.github/workflows/phase3.yml`): se lanza sola al acabar «Fase 2» (workflow_run) y
  no corre sobre resultados marcados como STALE. Bases: 2 mejores por ascensión en medio y caro. Pares único ×
  keystone, único × notable de ascensión, keystone × notable, linaje × único, linaje × keystone; solo cuentan los que
  mejoran la build y superan a su mejor pieza suelta («extra»). ~160 s por base.
- `optimizer/validate.lua`: reconstruye builds de la fase 2 y desglosa el FullDPS por habilidad (para revisar el top).
- **Parche 1.0.0c** (aviso de Hugo): el motor está fijado a PoB2 v0.26.0, que es la última etiqueta publicada a las
  00:00 del 20-12. Cuando PoB saque versión para 1.0.0c: cambiar `POB_TAG` en `setup.sh` (la caché de `vendor` en
  Actions se invalida sola con el hash de setup.sh), relanzar precios, cribado, fase 2 y fase 3.

- **Fase 2 v2 (descartada, hash en STALE)**: al validar el top con `optimizer/validate.lua` salieron dos fallos más de
  PoB 0.26: (1) en Flameblast, Snap y Living Bomb la entrada de la habilidad en FullDPS es 3–11× su DPS normal
  (Oracle Flameblast medio 1,54M frente a 133k); (2) Armour Implosion (elegido en 309 builds) y Deadly Resolve se
  cuentan siempre, aunque necesitan armadura rota por otra fuente o recibir golpes.
- **Fase 2 v3** (lanzada 00:49): DPS de la habilidad principal acotado a su DPS normal y esos disparos fuera
  (`DEATH_SUPPORTS` en phase2.lua, con comentario de cada grupo). Lo que ya parecía sólido en la v2: maldiciones con
  Doedre's Undoing + Imminent Doom + Wasting Hex (Acolyte Despair medio ~191k por ~2,3 div, EHP 12,6k).
  Relanzamientos parciales: línea `gems: A,B` en `optimizer/phase2.trigger` (el merge solo sustituye esas filas).

## Siguiente paso
1. Revisar `results/phase2/ranking.md` cuando termine Actions; validar a mano el top (bugs de PoB, mods raros).
2. Informe visual de la fase 2 (mismo estilo que el cribado) y precio de los soportes de linaje (ahora solo en «caro»).
3. Pendiente en la fase 2: joyas, offhand (escudo/carcaj/foco), auras y heraldos con el Espíritu, gemas con +calidad
   distinta de 20, escenario de mapeo de verdad (ahora índice aproximado: DPS × cobertura de área/proyectiles).
4. Fase 3: cada único y soporte de linaje × keystones y nodos de ascensión de los mejores (sinergias por pares).
5. Contrastar con poe.ninja: códigos PoB de las builds top (Hugo los pega) → `ranking/ingest`.

## Reglas de trabajo en el repo
- `git pull --rebase` antes de cada push.
- Commits pequeños y en español.
