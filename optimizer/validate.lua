-- Reconstruye builds de la fase 2 y desglosa su FullDPS por habilidad (para revisar a mano).
-- Uso (desde vendor/PathOfBuilding-PoE2/src): luajit ../../../optimizer/validate.lua builds.jsonl
local ARGS = { unpack(arg) }
PHASE2_LIB = true
local P = dofile("../../../optimizer/phase2.lua")
local S = P.S
local dkjson = require("dkjson")
for line in io.lines(ARGS[1]) do
  local b = dkjson.decode(line)
  local wb = b.items and b.items["Weapon 1"] and b.items["Weapon 1"].base
  b.weapon = wb or "ninguna"
  S.rebuildRow(b)
  S.mainGroup().includeInFullDPS = true
  for slot, it in pairs(b.items or {}) do if it.raw then P.equip(slot, S.makeItem(it.raw)) end end
  S.fullRecalc()
  local o = build.calcsTab.mainOutput
  local res = { key = b.key, FullDPS = o.FullDPS, CombinedDPS = o.CombinedDPS, TotalEHP = o.TotalEHP, skills = {} }
  for _, sk in ipairs(o.SkillDPS or {}) do
    res.skills[#res.skills + 1] = { name = sk.name, dps = sk.dps, count = sk.count, trigger = sk.trigger, source = sk.source }
  end
  io.stdout:write("@@VAL@@", dkjson.encode(res), "\n")
end
