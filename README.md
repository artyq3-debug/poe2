# poe2 — optimizador de builds de Path of Exile 2

Usa **Path of Building 2** (PoB2) sin interfaz como motor de cálculo del juego, y encima
un optimizador que prueba miles de variantes de árbol y gemas para buscar las mejores builds
según daño o daño/defensa.

## Estructura
- `setup.sh` — descarga PoB2 (versión fija), compila LuaJIT y luautf8 en `vendor/` (no se sube al repo).
- `engine/eval.lua` — carga una build (XML de PoB) y devuelve DPS, EHP, resistencias, etc. en JSON.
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

## Limitaciones
- El resultado depende del equipo: para comparar arquetipos hay que fijar el mismo presupuesto de equipo.
- PoB no mide la velocidad para limpiar mapas, la comodidad de juego ni el coste del equipo.
