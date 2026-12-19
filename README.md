# poe2 — optimizador de builds de Path of Exile 2

Usa **Path of Building 2** (PoB2) sin interfaz como motor de cálculo del juego, y encima
un optimizador que prueba miles de variantes de árbol y gemas para buscar las mejores builds
según daño o daño/defensa.

## Estructura
- `setup.sh` — descarga PoB2 (versión fija), compila LuaJIT y luautf8 en `vendor/` (no se sube al repo).
- `engine/eval.lua` — carga una build (XML de PoB) y devuelve DPS, EHP, resistencias, etc. en JSON.
- `ranking/` — ranking de clases de ascensión (ver `PLAN.md`): ingesta de códigos PoB, evaluación en lote, precios y agregado.
- `tests/` — pruebas (`python3 -m unittest tests.test_ranking`) y generador de builds sintéticas.
- `optimizer/` — búsqueda (greedy, después genético).
- `builds/` — builds de partida.
- `results/` — rankings y comparativas.

## Uso
```bash
./setup.sh
cd vendor/PathOfBuilding-PoE2/src
LUA_PATH="../runtime/lua/?.lua;../runtime/lua/?/init.lua;./?.lua" \
LUA_CPATH="../../luautf8/?.so" \
../../LuaJIT/src/luajit ../../../engine/eval.lua ../../../builds/mi_build.xml
```

## Ranking de ascensiones
```bash
python3 -m ranking.ingest entradas.txt   # códigos/enlaces PoB, uno por línea
python3 -m ranking.evaluate              # → results/raw.jsonl
python3 -m ranking.prices fetch          # opcional, precios de únicos
python3 -m ranking.aggregate             # → results/ranking.md, ranking.csv, frontera.png
```

## Fase 1: cribado (clase de ascensión × habilidad)
```bash
python3 -m optimizer.screen --jobs 2        # reanudable → results/screen/raw.jsonl, done.txt
python3 -m optimizer.screen_report           # → results/screen/ranking.md, ranking.csv, raw.jsonl.gz
./optimizer/vm.sh                            # lo mismo en una VM con muchos núcleos (usa nproc)
```
Opciones: `--classes Warrior,Witch`, `--skills "Molten Blast"`, `--limit N`. Variables: `SCREEN_LEVEL`,
`SCREEN_LAMBDA`, `SCREEN_SUPPORTS`, `SCREEN_LINEAGE=1` (incluir soportes de linaje).

## Limitaciones
- El resultado depende del equipo: para comparar arquetipos hay que fijar el mismo presupuesto de equipo.
- PoB no mide la velocidad para limpiar mapas, la comodidad de juego ni el coste del equipo.
