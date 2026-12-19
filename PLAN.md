# Plan: ranking de todas las clases de ascensión (PoE2 1.0)

## Decisiones (Hugo, 19-12-2026)
- **Fuente:** personajes reales del top del ranking (poe.ninja, liga Conquerors of Wraeclast, softcore).
- **Métricas:** DPS total, daño × defensa y daño por precio del equipo.
- **Motor:** PoB2 v0.26.0 sin interfaz (`setup.sh`, `engine/eval.lua`).

## Pasos
1. **Descarga:** por cada una de las 22 clases de ascensión, los N mejores personajes (N≈50) de poe.ninja con su export de PoB.
   Dominios necesarios: `poe.ninja`, `pobb.in` (y `pathofexile.com` para el ranking oficial).
2. **Evaluación:** pasar cada build por `engine/eval.lua` con la misma configuración (jefe pinnacle,
   sin buffs exóticos) → `results/raw.jsonl` (FullDPS, TotalEHP, golpe máximo por tipo, resistencias).
3. **Precio:** valorar el equipo de cada personaje con los precios de poe.ninja → coste en divines.
4. **Agregado por clase de ascensión:** mediana y percentil 75 de:
   - DPS
   - DPS × EHP (media geométrica normalizada)
   - DPS / precio del equipo
5. **Salida:** tabla y gráficas (frontera daño/defensa por clase de ascensión) en `results/`.

## Cautelas
- Clases de ascensión con pocos jugadores en el top → muestra pequeña, se marca.
- El DPS de PoB depende de la configuración (cargas, debuffs del enemigo): la fijamos igual para todas.
- Las builds de minions, tótems y trampas se miden con el DPS combinado de PoB; puede infravalorar o sobrevalorar algunas.
