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

## Resultados (20-12-2026, 01:50) — fase 2 v3 y fase 3 válidas
- **Fase 2 v3** (`results/phase2/ranking.md`, `index.html`): 1.037 builds, 0 errores, 1.019 con resistencias al 75 %,
  todas con requisitos cumplidos. Validado: el DPS cuadra con el de la habilidad principal (solo 3 filas difieren algo)
  y ya no entra ningún disparo irreal. Top DPS contra jefe (escenario medio):
  - barato: Acolyte of Chayula · Oil Barrage 662k (0,3 div); Detonate Dead ~410–450k si hay cadáveres (0,5/s supuesto).
  - medio: Titan · Hammer of the Gods 1,44M (14,8 div, Zerphi's Infamy, ya con el límite de Gloria); Titan ·
    Supercharged Slam 1,30M; Acolyte · Oil Barrage 1,29M.
  - caro: Acolyte · Supercharged Slam 6,2M (434 div: Mageblood + Atsak's Sight + Zerphi's/Garukhan's).
  - Maldiciones + Doedre's Undoing + Imminent Doom + Wasting Hex: Acolyte · Despair medio ~191k por ~2,3 div.
  - Patrones: Zerphi's Infamy (8 div) aparece en casi todo el top de medio/caro; Acolyte of Chayula domina.
- **Fase 3** (`results/phase3/ranking.md`, 108 bases, 0 errores, ~176 s/base): sobre builds ya optimizadas no hay
  combos ocultos grandes; el mayor «extra» es ×1,07 (Garukhan's Resolve + Mageblood en Spirit Walker Oil Barrage).
  Barato y útil: Venopuncture (0 div) + Crimson Assault ×1,18 en Supercharged Slam (Disciple, Chronomancer,
  Stormweaver). Mageblood + Chaos Inoculation ×1,12–1,14 en Detonate Dead. Lectura: la fase 2 ya recoge casi todo lo
  que dan las piezas sueltas; para combos de verdad hay que buscarlos desde builds base distintas (no solo el top).
- Hay ejecuciones de fase 3 anteriores sobre la v1/v2 en el historial de commits: no valen (la última, run 50559755991,
  es la buena).

## 20-12-2026 (mañana/tarde)
- Informes visuales: cribado https://claude.ai/artifact/RgZVCZTWQYtD6t5WAGN3Vu, fase 2
  https://claude.ai/artifact/87nRwjJ1szYym51C4JL1jg, fase 3 https://claude.ai/artifact/BDpAhYWAh6auqJqFM3KRHV
  (artifacts privados de Hugo; los HTML también están en `results/*/index.html`).
- `.github/workflows/fetch.yml`: descarga las URLs de `fetch/urls.txt` a `fetch/out/` (para lo que la sesión no
  alcanza). Hugo autorizó crear workflows así. Usado para 2 builds públicas de Doedre's Undoing (Blood Mage, 0.3):
  en nuestro motor Dark Consequences da 27,6k (igual con la config del autor); son de otro parche, no comparables.
- **Doedre's / Dark Consequences frente a poe.ninja (top 7–12M, Infernalist/Blood Mage)**: las builds reales usan
  Spell Cascade (sobrescribe el suelo maldito → más sapos y dispara Imminent Doom), Blasphemy + Temporal Chains,
  Controlled Destruction, Execute III, Eldritch Battery/MoM y acumulan Inteligencia (el daño base de Doedre's sale
  de ahí). Nuestro mejor: ~191k medio / ~250k caro. Pendiente: relanzar la fase 2 de maldiciones forzando Spell
  Cascade/Blasphemy y Demon Form, o (mejor) comparar con códigos PoB reales.
- **poe.ninja**: Hugo añadió poe.ninja, pathofexile.com, pobb.in y poe2db.tw a los dominios permitidos, pero esta
  sesión sigue con 403 (los permisos de red se fijan al abrir la sesión): en un chat nuevo deberían funcionar.
  Aun con red, los endpoints de builds/personajes/PoB de poe.ninja son internos y no permitidos para terceros
  (docs): no automatizar. Opciones: Hugo pega códigos PoB; pedir permiso a poe.ninja; API oficial de GGG
  (pathofexile.com/developer/docs, requiere registrar una app) para perfiles públicos.
- 16:11: con «Todos los dominios» en la app la sesión ya llega a poe.ninja, pathofexile.com y pobb.in (sin chat nuevo).
  Precios descargados directamente (`python3 -m ranking.prices fetch`). API oficial de GGG (docs revisadas): el
  ladder de PoE2 (`GET /league/<liga>/ladder?realm=poe2`, scope `service:leagues:ladder`) exige un cliente
  confidencial registrado con GGG y solo da la lista de personajes; equipo y árbol solo de la cuenta propia
  (`account:characters`, con autorización del usuario). No da las builds del top.

## 20-12-2026 (tarde): contraste con poe.ninja y ampliación
- Contraste con la página pública de poe.ninja (`results/compare/poeninja_2026-12-20.md`): top 100 por DPS dominado por
  Dark Consequences (~60), Deadeye Spiral Volley (~25), Acolyte Poisonburst Arrow, Thunderous Impact, Guillotine…
- Fallos nuestros detectados y corregidos: (1) el catálogo solo cogía gemas Tier > 0 → 125 habilidades nunca cribadas
  (cribado de las nuevas hecho: 8.434 filas, 6.781 con daño); (2) el cribado con equipo blanco dejaba fuera builds que
  dependen del equipo → modo `--all` de la fase 2 (todas las parejas, presupuesto medio, 1 vuelta, `P2_DIR=phase2_all`,
  `.github/workflows/phase2_all.yml`, encadenado al cribado; lanzado a las 16:40, 6.896 trabajos) y parejas de
  poe.ninja en `results/compare/meta_pairs.json`; (3) fase 2 sin mano secundaria ni Espíritu → añadidos: carcaj/escudo/
  foco/segunda arma (dos manos con Giant's Blood forzado), hasta 3 habilidades persistentes Tier > 0 y Blasphemy +
  maldición, con penalización si se pasa del Espíritu. Probado: Master at Arms Eviscerate medio 303k (escudo),
  Deadeye Spiral Volley medio 123k (carcaj).
- Diferencia que no es un error: poe.ninja muestra el DPS con la config de PoB de cada jugador (cargas, buffs);
  nosotros, config fija prudente (Spiral Volley: 0 cargas de frenesí).
- Pendiente: Thunderous Impact sale 239k con equipo blanco (es «Trigger»): revisar si se puede usar sola. Joyas,
  frascos/charms. Detalles (`details.jsonl.gz`) de las habilidades nuevas para el DPS realista.

## 20-12-2026 (noche): cadena nueva de 3 pasos encadenados en Actions
1. «Fase 2 completa» (`phase2_all.yml`, `--all`, P2_ROUNDS=1, presupuesto medio): todas las parejas, ahora con
   joyas (una rara de prueba en todos los huecos para que el árbol greedy valore los huecos + únicas hueco a hueco).
2. «Combos» (`combos.yml`, `optimizer/combos.lua|py`): sobre cada build, todas las piezas sueltas (únicos de cada
   ranura, joyas únicas, keystones, notables de ascensión), pares entre las candidatas (6 mejores por ranura + las
   «con mecánica» que no hunden la build) y tríos desde los 20 mejores pares. Sin tope de precio. ~75 s/build.
3. «Reconstrucción» (`final.yml`, `phase2.py --combos`, P2_DIR=final): por ascensión 15 habilidades (10 por
   ganancia estimada, 3 por DPS, 2 por vida) × (sin combo + 6 combos) × 3 presupuestos, combo forzado
   (`job.forced`: únicos fijos, nodos siempre asignados) y todo lo demás reoptimizado. `optimizer/final_report.py`
   → `results/final/ranking.md|csv`: listas DPS, inmortal (EHP con DPS ≥ 100 k) y equilibrada, por presupuesto.
- Presupuestos nuevos: barato 0–10 div, medio 10–50, caro 50+ (CAP en phase2.lua y CAPS en phase2.py).
- Arreglado: evaluar nodos añadidos (addNodes) con ITEM_FAST (nodeAlloc) daba 0. **La fase 3 v3 tenía este fallo
  en keystones y notables** (sus pares U×K, U×N, K×N no son fiables); los combos nuevos ya usan la aceleración buena.
- Las builds de la fase 2 guardan ahora las joyas en `items` y el Espíritu en `spirit`; para reconstruirlas hay
  que llamar a `restoreSpirit` (combos.lua lo hace). Reproducción comprobada: 744.124 = 744.124.
- Pendiente: frascos y charms; soportes de linaje en los combos; página web de la clasificación final.

## 21-12-2026: cadena completa terminada
- Fase 2 completa (6.896 builds, 0 errores), Combos (6.876, 0 errores, mediana 65 s) y Reconstrucción (5.437 builds,
  0 errores, 29 fuera de presupuesto) → `results/final/ranking.md|csv|index.html`.
- 360 de 535 parejas ascensión·habilidad·presupuesto mejoran > 2 % al montar la build alrededor de un combo.
  Piezas más repetidas: Apron of Emiran (sangrado agravado, ×4–5 en builds de sangrado), Atsak's Sight (críticos
  envenenan), Heartstopper, Heart of the Well, Mageblood (solo 50+ div), Silks of Veneration, Grand Spectrum.
- Top DPS (contra jefe): 0–10 div Titan Guillotine 1,7 M (1,8 div); 10–50 Titan Guillotine 5,0 M; 50+ Titan
  Guillotine 16,2 M. Dominan los golpes lentos de sangrado (Guillotine, Siege of Sands/Time).
- Arohongui's Bloodmoon: PoB cuenta cada lanzamiento como impacto, pero relanzar solo hace crecer la misma luna,
  que sale al acabar su duración (1,3 s) → `realistic.py` (GROWING_MOON, moon_rate) la baja a ~1/10.
- Problemas abiertos: (1) builds muy frágiles (vida+EE ~2.500–3.500, EHP 5–9 k): el objetivo pesa poco la vida
  (0,5·ln) → la lista «inmortal» sale con DPS bajos; subir el peso o añadir un objetivo EHP para una pasada
  «tanque». (2) Blood Mage Wardbound Minions EHP 208 k: sospechoso (posible tope de iteración de EHP como Grasping
  Wounds), revisar. (3) Frascos/charms y soportes de linaje en combos sin modelar.

## 21-12-2026 (mediodía): pasada «tanque» y lista inmortal por golpe máximo
- `final_tank.yml` (SCREEN_LAMBDA=2, P2_TANK=1: + evasión, bloqueo, armadura, caos en el objetivo): mismas 5.437
  builds. Mediana tanque/daño: DPS ×0,59, golpe máximo del peor tipo ×2,75, vida+EE ×1,27.
- El EHP de PoB se dispara con «parte de la pérdida de vida se previene» (Blood Mage: 208 k de EHP con golpes
  máximos de 13–15 k) → la lista «inmortal» usa el golpe máximo del peor tipo (PhysMaxHit… ChaosMaxHit, ahora en la
  salida de phase2.lua; para resultados viejos, `restats.yml` / `optimizer/restats.py`).
- Las ejecuciones de Actions usan el workflow del commit que las lanzó: un cambio al YAML a mitad de ejecución no
  cuenta (por eso el paso restats añadido a final_tank no corrió).
- Resultado: daño y tanque quedan muy separados (daño: 1–16 M con golpe máx. 3–4 k; tanque: 15–18 k con 100–400 k
  de DPS). La «equilibrada» (ln DPS + ln golpe) la ganan las de daño. Siguiente: pasada intermedia (λ≈1, mitigación
  a la mitad) o un mínimo de golpe máximo (p. ej. 6 k) como restricción en vez de peso.

## 22-12-2026: cadena completa con PoB 0.27.0 (soporte 1.0)
- Cambios: PoB 0.27.0, cargas de frenesí/poder/aguante al máximo, nivel 95, frascos y charms únicos, habilidades
  que da un único con ese único puesto y su nivel (Guillotine → Apron of Emiran, nivel 11…). Los resultados con
  0.26 (commit 288bd54) no valen: Guillotine/Siege/Anchor Drop/Thunderous Impact se usaban gratis a nivel 20.
- Cribado 8.789 filas, fase 2 completa 6.366, combos 6.366, reconstrucción 4.472 × 2 pasadas, 0 errores.
- Top DPS: 0–10 div Acolyte Cobra Lash 3,6 M / Eviscerate 2,8 M; 10–50 Acolyte Cobra Lash 9,8 M, Invoker Cobra Lash
  7,8 M, Acolyte Eviscerate 7,4 M; 50+ Acolyte Cobra Lash 29,6 M, Invoker Cobra Lash 25,5 M, Acolyte Shadow
  Extraction 20,9 M, Acolyte Eviscerate 17,6 M. poe.ninja (21-12): Eviscerate 13–51 M → ya mismo orden.
- Cobra Lash: casi todo es «Necrotic Poison DPS» (6,75 M de 9,77 M); no aparece en el top 100 de poe.ninja →
  comprobar cómo apila PoB el veneno. Reproducción con restats.lua exacta (9.768.946). validate.lua no restaura
  Espíritu ni joyas (sale más bajo): usar restats.lua.
- Dark Consequences sigue bajo (≤ 0,2 M): falta modelar Whispers of Doom / varias maldiciones / Withering
  Disintegration como en poe.ninja.

## 25-12-2026: PoB 0.28.0 (parche 1.0.1), revisión completa del código y tres pasadas
Los resultados con 0.27 (commit e2cd14a) no valen. Fallos encontrados y corregidos:
1. Mano secundaria: 36 % de las builds llevaban en la lista un escudo/arma que PoB no dejaba puesto (bastón + escudo). Ahora
   solo se prueba lo que `IsItemValidForSlot` admite; Giant's Blood solo con espada/hacha/maza; al final se comprueba.
2. 290 trabajos del cribado fallaban siempre: habilidades que da un arma única (29).
3. Maldiciones/Dark Consequences: el equipo se elegía sin soportes (DPS 0) → solo vida. 0,2 M → 1,6 M en la prueba.
4. Faltaban las recompensas de campaña (100 de Espíritu, +10 % resistencias, vida y maná) y el implícito de las bases.
5. Requisitos de atributos: solo contaban los objetos; ahora los de PoB (gemas, soportes, Giant's Blood ×3).
6. Joyas raras con 6 mods (máx. 4); Absent Amulet con 6 mods; raros demasiado perfectos para su precio (ahora 4/5/6 mods
   útiles de tier 4/3/2 a 0,3/2/15 div por pieza).
7. Builds con Espíritu negativo; charms siempre activos (quitados); Cradle of Blood sin coste de vida.
8. Voices, Megalomaniac… sin precio (solo existen corruptos) contaban como gratis: Voices vale ~430 div.
9. Un único elegido no se comparaba otra vez con un raro; el árbol se hacía sin la ascensión puesta.
Añadido: runas/núcleos/ídolos con precio, ungüento del amuleto, elección de base, calidad en armaduras, gemas de Espíritu al
nivel que permiten los atributos. Objetivo nuevo con golpe máximo real (P2_MINHIT=6000) y modos P2_MODE=single|area|defense →
results/final, final_area, final_tank; `final_report.py` saca 4 listas por presupuesto.

Segunda revisión (25-12, noche; la cadena lanzada antes se canceló):
10. Partes de las habilidades: PoB separa muchas en partes («Base»/«Sand Disk», tótem/disparo) y solo se miraba la primera.
    Unas 90 salían «sin daño» (Sandblast, Shield Wall, Rolling Slam, Siege Ballista…). `bestVariant()` elige la mejor parte y se
    guarda en `variant`; las que no salen en cada uso (Final Strike, Vs Frozen…) llevan `rate`.
11. Unas 90 habilidades «showAverage» (Skyfall, Snap, Flameblast, Sunder…): CombinedDPS es el daño de un uso, no por segundo,
    y sin dolencias. `mainDps()` lo pasa a DPS. El daño continuo de Incinerate y similares tampoco contaba.
12. Escudo o segunda arma obligatorios (Shield Wall, Gladiator's Prowess): ahora se equipan.
13. 21 soportes que añaden habilidades con condiciones que la build no cumple contra un jefe ya no suman.
14. Maná/vida: coste imposible de pagar = build no válida (`costOK`); `manaSecs` = segundos atacando sin parar.
    El coste de Eviscerate/Flicker Strike/Infernal Step es por uso, no por golpe.
15. El factor de uso real (Gloria, cadáveres…) se calcula con la cadencia de la build final (`detail`).
16. Los nodos de atributo se rehacían con otro atributo al reconstruir (combos y restats, ~3 %): `nodeAttr`.
18. (26-12) Habilidades de arma única con base rara (Starborn Onslaught, Graven Stakes, Azmerian Swarms, Batwing Brume, Perfect
    Draw) fallaban en la fase 2: arreglado con la fase 2 en marcha → hay que relanzarla al final para esas (los errores no
    cuentan como hechos). Partes que piden jefe congelado/aturdido llevan `rate`; Bitter Dead cuenta como cadáveres.
19. (26-12) TERMINADO con PoB 0.28.0: las tres reconstrucciones están en results/final, final_area y final_tank.
    `python3 -m optimizer.final_report` y `python3 -m optimizer.phase2_html` rehacen las listas y la web (4 listas × 3 presupuestos).
    `realistic.py` recorta además las partes que gastan cargas (2/s supuestas), las que solo salen al matar y las de voltereta.
    Infernal Step (la build de Hugo, Duelist) se rehízo aparte en local: puesto ~530 de 570 a 10–50 div.
    PENDIENTE: modelar gritos de guerra (condición Empowered: sin ella Rakiata's Flow no hace nada), estandartes y marcas;
    las 5 habilidades de arma única que fallaron en la fase 2 (máx. ~115 k, no entrarían arriba); comparar con poe.ninja.
17. Los errores del cribado ya no se callan (salen en el registro) y `results/screen/sin_dano.json` lista lo que queda a 0.
Sigue sin modelar: elecciones de campaña, joyas con radio en los mejores huecos, varias maldiciones, desgaste de frascos.

## Siguiente paso
1. Revisar a mano 3–5 builds del top en PoB con interfaz (Hugo): exportar a código PoB desde `raw.jsonl.gz` (falta
   un exportador `optimizer/export_pob.py`).
2. Fase 2: joyas, offhand (escudo/carcaj/foco), auras y heraldos con el Espíritu, gemas +nivel por calidad, frascos y
   charms; escenario de mapeo de verdad. Eso acercará los números a los de poe.ninja (top 12M).
3. Fase 3 desde más bases (top 5 por ascensión y presupuesto barato) y tríos solo para los mejores pares.
4. Contrastar con poe.ninja: códigos PoB de las builds top (Hugo) → `ranking/ingest`.
5. Parche 1.0.0c: cuando PoB2 publique versión, subir `POB_TAG` y relanzar todo.
6. Los informes HTML llevan cientos de imágenes incrustadas: si hay que compartirlos fuera, repartir los iconos en
   varios ficheros.

## Reglas de trabajo en el repo
- `git pull --rebase` antes de cada push.
- Commits pequeños y en español.

## 26-12-2026 (tarde): prueba con builds reales — LO SIGUIENTE
El motor reproduce exacto lo que da poe.ninja (tests/builds/*.xml, sin nombres): Eviscerate Master at Arms 89.451.936 y
Eviscerate Acolyte 699.620.764. Falla lo que prueba el buscador, no el cálculo. Factor de cada pieza (quitándola):
- Rabia 30 (`multiplierRage`, PoB la deja a 0): ×2,1. Rabia máxima extra con Eternal Rage: ×1,7. Berserk: ×1,2.
- War Banner plantado con valor 50: ×1,4. Sniper's Mark: ×1,2.
- 6 cargas de frenesí en vez de 3 (guantes +2 por corrupción, Legacy of Greymake, From Nothing…): ×1,5.
- Acolyte: Into the Breach (Waking Dream + Choice of Power, llamas moradas): ×2,9. Marchitar 10 + Withering Disintegration: ×1,5.
- +niveles: gema a nivel 38–40 (armas +5 cada una, amuleto +3, guantes +2, Prism of Belief +3).
Reglas de configuración de poe.ninja: https://poe.ninja/docs/pob-rules-poe2 (cargas solo si la build las genera).
No lanzar otro cálculo completo hasta que el buscador llegue solo a ese nivel con el mismo presupuesto.
poe.ninja: nada de recorrer personajes en masa (builds/personajes/PoB cerrados a terceros). Solo unos pocos a mano, a petición de Hugo.

## 26-12-2026 (noche): refuerzos en el buscador y validación

Lo que se añadió a `phase2.lua` / `screen.lua` (commit de esta sección):
- Configuración con las reglas públicas de poe.ninja (`applyConfig`): rabia al máximo solo si algo la genera, marchitar ×10 solo con fuente,
  estandarte plantado con 50 de valor, golpeado/crítico hace poco, enemigo sangrando/helado/ardiendo, exposición si hay fuente.
- Cargas (`justifyCharges`): solo si hay generador (Sniper's Mark o Combat Frenzy; poder y aguante con Charge Profusion II). Lo usado queda en `config` de la fila.
- Marca, maldición lanzada a mano, grito de guerra, un estandarte y soportes en las auras; Into the Breach y similares con soportes (en `spirit`, prefijo `@`).
- Variantes de únicos (Mageblood, Heart of the Well, Prism of Belief), catalizadores, corrupciones, Giant's Blood con Flesh Crucible.
- Árbol: `refineTree` (podar y volver a crecer) y reparto de atributos. Nada se cambia por algo peor (soportes, auras, árbol).
- «Caro» usa mods T1 al 80 % (antes T2 al 70 %).
Precios ESTIMADOS (no de poe.ninja): raros caros 50 div, corrupción 3/10 div, Prism of Belief con la habilidad buena 5 div.

Validación (`tests/validate_builds.lua`: 89.451.936 y 699.620.764 exactos). Objetivo justo = la build real con NUESTROS raros:
| Eviscerate | real | real con nuestros raros | buscador solo |
|---|---|---|---|
| Acolyte of Chayula | 700 M | 202 M | 109–166 M (antes 16,6 M) |
| Master at Arms (golpe mín. 2.300) | 89 M | 54,5 M | 39–50 M |
Infernal Step (Master at Arms): 1,69 M caro, 0,88 M medio (antes 0,185 M medio). 8 parejas al azar, una vuelta: ×1,4 a ×13,7, sin errores.
Límites: entre ejecuciones el resultado varía ~±40 % (óptimos locales); no se modelan objetos espejo, doble corrupción ni guantes con joya.

Siguiente paso: cadena completa relanzada (cribado → fase 2 → combos → reconstrucción ×3, ~24 h estimadas). Al acabar: informe, web, comparar con poe.ninja.

### 27-12 (mañana): limpiar mapas, Treefingers y precio de los únicos caros

- Lista de área: ya no es DPS × enemigos, sino segundos en limpiar un grupo tipo (25 normales y un raro de mapa cargado; vida ESTIMADA:
  32.956 × 3 y × 40). Fórmula única en `realistic.py` (`clear_time`) y `phase2.lua` (`clearTime`). Eviscerate no se queda sin cargas en mapas
  (cada muerte alarga el uso). Salió de una guía que enseñó Hugo: antes contaba como habilidad de un solo objetivo.
- `worthIt`: un único de más de 5 div tiene que mejorar algo de verdad (440 div → al menos un 6 %).
- Variante Treefingers para armas a dos manos (Giant's Blood sin gastar puntos, 0,1 div).
- `tests/builds/eviscerate_acolyte_agnar.xml`: tercera build real, 21.469.700 DPS exactos, unos 55 div en piezas con precio más los raros.
- Pendiente: Whispers of the Damned da daño extra de caos y PoB 0.28 no lo calcula (sale igual con y sin el grito).

### 27-12: soportes con condición que PoB regala

`CONDITIONAL` en `screen.lua`: Zerphi's Infamy (50 de Gloria por uso = 1.000 de vida gastada), Garukhan's Resolve (12 de combo), Hit and Run,
Meginord's Pride, Ambrosia, Dauntless. PoB suma su daño sin descontar la condición. Fuera de la búsqueda. La fase 2 completa del 27-12 SÍ los
lleva (Zerphi's en el 43 % de las builds): sus DPS están inflados; `support_factor` lo corrige al elegir qué reconstruir.
Validación corregida (sustituye a la tabla del 26-12): Acolyte 70 M (justo: 202 M), Master at Arms 32 M (justo: 54,5 M).
En las habilidades que ya usan Gloria (Sandblast) Zerphi's sí tiene sentido: pendiente de modelar.

### 28-12: resultado casi final, segunda tanda y relleno

- Informe: Ferocity cuenta solo las cargas recuperables (~2/s); fuera las builds que se vacían en menos de 5 s.
- «Segunda tanda» (`final_rest.yml`, `P2_REST=1`): las 60 mejores habilidades en sus otras ascensiones buenas y `REAL_PAIRS`.
- FALLO: los trozos usaban `ref: main`; un cambio en `phase2_report.py` con la reconstrucción en marcha cambió la lista de trabajos y unos
  trozos repitieron builds y otras (2.174) no se calcularon. Arreglado: los trozos usan `github.sha`. «Relleno» (`final_fill.yml`,
  `optimizer/fill_keys.json`) calcula las que faltan → `results/fill_*`.
- `git pull --rebase` fallaba en el merge por cambios sin añadir → `--autostash`.
- Eviscerate, +50 div (PoB / descontando cargas): Oracle 144 M / 33 M (~1.410 div), Acolyte 137 M / 31 M (~560 div), Master at Arms 113 M / 25 M (~1.090 div).
  10–50 div: Acolyte 16,7 M, Oracle 12,9 M, Master at Arms 7,7 M (la real de los dos Agnar: 21,5 M con ~55 div).
- Infernal Step: mejor en Titan (11,8 M) y Shaman; Master at Arms 5,3 M / 0,55 M / 0,46 M.

**Definitivo (28-12, 18:30):** Segunda tanda (1.158 + 1.077) y Relleno (753 + 1.231 + 190) completos y juntados; informe y web hechos.
Oil Barrage «Empowered» queda fuera del informe: gasta cargas de poder y ninguna de esas builds las genera (`NEEDS_CHARGE`). Pendiente: que el
buscador pueda añadirle un generador de cargas de poder (pide solo 0,67/s) o medir la parte normal.
Los trozos repetidos dan resultados algo distintos con la misma clave: el que queda es el último, no el mejor.
Siguientes ideas: Zerphi's en habilidades con Gloria propia, Whispers of the Damned, raros con precio real, varias maldiciones a la vez.

### 28-12 (noche): por qué Eviscerate no salía arriba

- La lista de jefes descuenta cargas (2/s supuestas): Eviscerate gasta 1 carga cada 3 golpes y se queda en ~22 % de lo que da PoB. poe.ninja no descuenta.
  Pestaña nueva «Como poe.ninja» (orden por `pobDPS`): Eviscerate 5.º (Oracle) y 8.º (Acolyte) en +50 div, 31.º en 10–50.
- El buscador se queda corto: la build real de Acolyte con nuestros raros da 202 M y la nuestra 137 M (el primero de la lista tiene 175 M).
- Las cinco builds reales menos una llevan Engage (3 cargas de golpe a un enemigo con Parry); dos llevan además runas de +50 % de carga extra. Nosotros no lo buscamos.
Siguiente paso propuesto: modelar Engage + Charge Profusion II como fuente de cargas y sembrar la búsqueda con la estructura de las builds reales.
