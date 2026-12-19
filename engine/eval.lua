-- Evalúa una build de PoB2 sin interfaz y devuelve sus estadísticas en JSON.
-- Uso (desde vendor/PathOfBuilding-PoE2/src):
--   luajit ../../../engine/eval.lua ruta/build.xml
local buildPath = arg[1]

dofile("HeadlessWrapper.lua")
local dkjson = require("dkjson")

if buildPath then
  local f = assert(io.open(buildPath, "r"))
  loadBuildFromXML(f:read("*a"), "eval")
  f:close()
else
  newBuild()
end

local out = build.calcsTab.mainOutput
local keys = {
  "TotalDPS", "CombinedDPS", "FullDPS", "TotalDot", "PoisonDPS", "BleedDPS", "IgniteDPS",
  "Life", "EnergyShield", "Mana", "Spirit", "Armour", "Evasion",
  "FireResist", "ColdResist", "LightningResist", "ChaosResist",
  "TotalEHP", "PhysicalMaximumHitTaken", "FireMaximumHitTaken",
  "ColdMaximumHitTaken", "LightningMaximumHitTaken", "ChaosMaximumHitTaken",
}
local result = {}
for _, k in ipairs(keys) do result[k] = out[k] end
io.stdout:write("@@RESULT@@", dkjson.encode(result), "\n")
