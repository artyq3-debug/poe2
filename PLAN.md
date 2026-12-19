# Plan: buscar las mejores builds de cada clase de ascensión (PoE2 1.0)

Objetivo: encontrar por cálculo las mejores builds de cada una de las 22 clases de ascensión,
**incluidas las que nadie juega**. El ranking de jugadores se usa solo para validar, no como punto de partida.

## Decisiones (Hugo, 19-12-2026)
- Métricas: DPS total, daño × defensa, daño por precio del equipo.
- Motor: PoB2 v0.26.0 sin interfaz (`setup.sh`, `engine/eval.lua`).
- Se explora todo el espacio: árbol, ascensión, habilidades, soportes, objetos únicos y equipo.

## Dos tipos de variables
1. **Decisiones** (se optimizan): nodos del árbol, nodos de ascensión, habilidad principal y secundarias,
   soportes, objetos únicos, mods del equipo raro.
2. **Condiciones de partida** (no se optimizan, se evalúan como escenarios): estado del enemigo,
   cargas, minions vivos, tiempo de colocar trampas o tótems, movimiento del jefe.
   Si se optimizaran, el buscador "haría trampa" eligiendo condiciones irreales.
   Cada build se evalúa en varios escenarios: jefe pinacle realista, mapeo y peor caso.

## El espacio de búsqueda
- Árbol: ~5.400 nodos en los datos (pasivos, ascensión, variantes); ~120 puntos + ascensión.
  Imposible de enumerar (más de 10^150 combinaciones) → búsqueda heurística.
- Gemas: ~1.240 entradas (habilidades + soportes).
- Únicos: lista finita → cada único es un "gen" que se puede activar en su ranura.
- Raros: infinitos → plantillas por presupuesto (barato / medio / caro) con los mods posibles por base y nivel.

## Fases
1. **Cribado**: cada clase de ascensión × cada habilidad principal viable, con árbol greedy y equipo estándar
   → puntuación rápida. Nada se descarta por no ser meta.
2. **Búsqueda profunda**: algoritmo genético (con cruce, para combinar piezas que solo funcionan juntas)
   sobre los mejores candidatos de cada clase de ascensión, más una muestra aleatoria de combinaciones raras.
3. **Caza de sinergias**: barrido por pares (único × keystone / grupo de notables / nodo de ascensión).
   Interacción = f(A+B) − f(A) − f(B) + f(base). Una interacción alta y positiva = combo oculto.
4. **Escenarios**: las builds finales se evalúan en todos los escenarios; se reporta la media y el peor caso.
5. **Validación**: revisar a mano el top. PoB ignora los mods que no sabe interpretar y puede tener fallos,
   así que una build "rotísima" puede ser un bug. Se marca cualquier mod no soportado.
6. **Contraste con el ranking** (poe.ninja): ¿encontramos lo que juega la gente? ¿Qué encontramos que nadie juega?

## Cómputo
- Medido aquí: ~29 ms por recálculo con una build vacía; una build real costará más (hay que medirlo).
- Cada evaluación es independiente → se paraleliza de forma trivial.
- Esta sesión tiene 2 núcleos (~50.000–100.000 evaluaciones por hora). Para la búsqueda completa conviene
  una VM con muchos núcleos (p. ej. instancia spot de 32–64 vCPU en Azure o AWS) o un contenedor por clase de ascensión.

## Dominios de red necesarios
`poe.ninja`, `pobb.in`, `pathofexile.com` (precios y validación).

## Estado (19-12-2026, noche)
Hecho y probado (ver `README.md`):
- **Motor en lote** (`engine/eval.lua`): varias builds por proceso; con 2 núcleos, 6 builds en ~4,7 s
  incluyendo la carga de PoB (~3 s una vez por proceso). Corregido un fallo: `HeadlessWrapper` pisaba `arg`,
  así que antes siempre se evaluaba la build vacía.
- **Primer escenario** (`POE2_CONFIG=reset`): se descarta la configuración del autor y el enemigo es jefe pinnacle.
  Base para la fase 4: los demás escenarios serán conjuntos de `configTab.input` fijos.
  En una prueba, la misma build da 88 de DPS con config fija y 212 con la del autor (cargas, Onslaught).
- **Fase 6 (contraste con el ranking)**: `ranking/` — ingesta de códigos PoB, evaluación en paralelo con caché,
  precios de únicos (API pública de economía de poe.ninja), agregado por ascensión y gráfica de frontera.
- PoB2 v0.26.0 tiene 27 ascensiones (incluida Abyssal Lich), no 22.

Restricción para la fase 6: la documentación de poe.ninja (https://poe.ninja/docs/api) dice que solo los endpoints
de economía son públicos; los de builds, personajes y exportación de PoB son internos y no se permiten a terceros.
Así que los personajes del ranking no se descargan en masa: la ingesta acepta códigos de PoB copiados a mano
o enlaces de pobb.in / poe2db.tw. Los dominios hay que permitirlos en la configuración de Claude (Capabilities).

## Estado (19-12-2026, fase 1)
- **Generador de cribado** (`optimizer/screen.lua` + `optimizer/screen.py`, informe en `optimizer/screen_report.py`):
  por cada clase × habilidad (10 × 290 gemas de habilidad) → arma blanca de la mejor base permitida (calidad 20),
  equipo estándar igual para todos (+60 vida y +17% a todas las resistencias por pieza, base de armadura según
  atributos de la clase), 5 soportes greedy (sin soportes de linaje, un tier por familia), árbol greedy con el
  calculador rápido de PoB (objetivo ln DPS + 0,5·ln(Vida+ES)), reajuste de soportes; después, por cada ascensión,
  8 puntos greedy y otro reajuste de soportes. Reanudable, en paralelo, trabajos barajados con semilla fija.
- **Fase 1b**: las 81 habilidades que concede un nodo de ascensión (brebajes de Pathfinder, Demon Form, estandartes
  de Knight…) se evalúan solo en su ascensión y con ese nodo asignado (`--granted`).
- **Tiempos medidos (build real, 2 núcleos):** recálculo completo de PoB ~41 ms (MAIN + CALCS); solo MAIN ~14 ms;
  calculador rápido (añadir un nodo) ~2,6 ms. Un trabajo clase × habilidad (todas sus ascensiones) ~12–20 s
  (~2.200 evaluaciones de árbol). Cribado completo: ~4 h con 2 núcleos, ~25 min en una VM de 32 vCPU (`optimizer/vm.sh`).
- **Pendiente en el cribado:** gemas por encima de nivel 20 y +niveles del equipo (fase 2), soportes de linaje y
  habilidades que dan los únicos (fase 3), habilidades secundarias (auras, heraldos, maldiciones; fase 2).

### Resultado del cribado (19-12-2026, GitHub Actions, 20 máquinas, ~35 min)
2.981 trabajos (2.900 clase × habilidad + 81 habilidades de ascensión) → 4.995 filas con daño. Informe: `results/screen/ranking.md`.
- **Con equipo blanco manda la habilidad, no la ascensión:** Oil Barrage, Rain of Arrows y Supercharged Slam
  encabezan casi todas las ascensiones (45k–100k DPS). Por eso el informe añade la **ventaja de la ascensión**
  (DPS frente a la mediana de esa habilidad en todas), que es la pista de sinergias reales.
- **Acolyte of Chayula** multiplica ×2,2–2,9 casi cualquier habilidad (proyectiles, veneno, rayo): coincide con su S
  en las tier lists. **Ritualist + Explosive Grenade** ×2,9: encaja con la discrepancia de Ritualist (muy jugada,
  mal valorada) → prioridad en la fase 2.
- **A revisar a mano antes de creérselo:** Detonate Dead (200k–340k; PoB supone cadáveres siempre disponibles,
  se muestra aparte), Hammer of the Gods (90k–200k en todas; posible límite de uso que PoB no aplica),
  EHP fijo de ~208.000 en Blood Mage (marcado «EHP?»).
- **Huecos de PoB 0.26:** Abyssal Lich no tiene nodos de ascensión (excluida). Navira (djinn de Disciple) sale sin daño.
- Corregido: los djinn de Disciple of Varashta fallaban por las comas del nombre (ya se crean bien).

Siguiente: revisar a mano Hammer of the Gods y Detonate Dead; elegir candidatos por ascensión para la fase 2
(top por DPS + top por ventaja) y montar el algoritmo genético con equipo por presupuesto.

## Estado (19-12-2026, 23:00) — revisión a mano y fase 2
Ver «Hecho el 19-12-2026» en `HANDOFF.md`. Resumen: precios por Actions; habilidades «cond.» corregidas con
escenarios (Gloria, cadáveres, lluvia; las de cargas no estaban infladas); fallo de EHP de Blood Mage localizado
(Grasping Wounds) y corregido; informe visual con iconos; fase 2 con equipo realista por presupuesto lanzada en
GitHub Actions. Cambio de método: la fase 2 es una búsqueda por coordenadas (equipo → únicos → soportes → árbol →
ascensión, 2 vueltas) en lugar de un genético: es más barata por evaluación y se puede repetir desde varias
semillas; el cruce de piezas que solo funcionan juntas queda para la fase 3 (barrido por pares).
