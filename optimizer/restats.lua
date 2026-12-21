-- Recalcula las estadísticas finales (finalStats) de builds ya hechas, sin optimizar nada:
-- se reconstruye cada build (árbol, ascensión, gemas, objetos, joyas, Espíritu) y se vuelve a leer.
-- Sirve para añadir campos nuevos (p. ej. golpe máximo por tipo) a resultados antiguos.
-- Uso (desde vendor/PathOfBuilding-PoE2/src): luajit ../../../optimizer/restats.lua builds.jsonl
-- Salida: "@@RS@@{key, ...estadísticas}" por build.
local ARGS = { unpack(arg) }
PHASE2_LIB = true
local P = dofile("../../../optimizer/phase2.lua")
local S = P.S
local dkjson = require("dkjson")
for line in io.lines(ARGS[1]) do
  if line:match("%S") then
    local b = dkjson.decode(line)
    local ok, res = pcall(function()
      b.weapon = (b.items and b.items["Weapon 1"] or {}).base or "ninguna"
      S.rebuildRow(b)
      S.mainGroup().includeInFullDPS = true
      for slot, it in pairs(b.items or {}) do
        if it.raw and build.itemsTab.slots[slot] then P.equip(slot, S.makeItem(it.raw)) end
      end
      P.restoreSpirit(b.spirit)
      S.fullRecalc(); P.refreshRequirements(); P.updateExclude()
      local st = S.finalStats()
      st.key = b.key
      return st
    end)
    if not ok then res = { key = b.key, error = tostring(res) } end
    io.stdout:write("@@RS@@", dkjson.encode(res), "\n")
    io.stdout:flush()
  end
end
