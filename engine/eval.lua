-- Evalúa una o varias builds de PoB2 sin interfaz y devuelve sus estadísticas en JSON
-- (una línea "@@RESULT@@{...}" por build). PoB se carga una sola vez, así que evaluar
-- muchas builds en el mismo proceso es mucho más rápido que lanzar uno por build.
--
-- Uso (desde vendor/PathOfBuilding-PoE2/src):
--   luajit ../../../engine/eval.lua build1.xml [build2.xml ...]
--   luajit ../../../engine/eval.lua --list ficheros.txt      (una ruta por línea)
-- Sin argumentos evalúa una build vacía (prueba de humo).
--
-- Configuración (variable de entorno POE2_CONFIG):
--   reset (por defecto) — se descarta la pestaña Configuration del autor y se usa la de
--                         PoB por defecto con el enemigo = jefe pinnacle. Misma vara de
--                         medir para todas las builds (cautela del PLAN.md).
--   keep                — se respeta la configuración que guardó el autor de la build.

-- HeadlessWrapper sobrescribe la tabla global `arg`: copiamos los argumentos antes.
local ARGS = { unpack(arg) }
dofile("HeadlessWrapper.lua")
local dkjson = require("dkjson")

local CONFIG_MODE = os.getenv("POE2_CONFIG") or "reset"
local BOSS = os.getenv("POE2_BOSS") or "Pinnacle"

local KEYS = {
  "TotalDPS", "CombinedDPS", "FullDPS", "TotalDot", "PoisonDPS", "BleedDPS", "IgniteDPS",
  "Life", "EnergyShield", "Mana", "Spirit", "Armour", "Evasion",
  "FireResist", "ColdResist", "LightningResist", "ChaosResist",
  "TotalEHP", "PhysicalMaximumHitTaken", "FireMaximumHitTaken",
  "ColdMaximumHitTaken", "LightningMaximumHitTaken", "ChaosMaximumHitTaken",
}

local function stripConfig(xml)
  -- Quita el bloque <Config>…</Config> (o <Config/>) para que PoB cree la configuración por defecto.
  xml = xml:gsub("<Config[%s>].-</Config>", "")
  xml = xml:gsub("<Config%s*/>", "")
  return xml
end

local function recalc()
  build.buildFlag = true
  runCallback("OnFrame")
end

local function mainSkillName()
  local ok, name = pcall(function()
    local group = build.skillsTab.socketGroupList[build.mainSocketGroup]
    local skill = group.displaySkillList[group.mainActiveSkill or 1]
    return skill.activeEffect.grantedEffect.name
  end)
  return ok and name or nil
end

local function evaluate(path)
  local result = { file = path, config = CONFIG_MODE }
  local ok, err = pcall(function()
    local xml
    if path then
      local f = assert(io.open(path, "r"))
      xml = f:read("*a")
      f:close()
    end
    if GlobalCache and GlobalCache.cachedData then wipeGlobalCache() end
    if xml then
      if CONFIG_MODE == "reset" then xml = stripConfig(xml) end
      loadBuildFromXML(xml, "eval")
    else
      newBuild()
    end
    if CONFIG_MODE == "reset" then
      build.configTab.input.enemyIsBoss = BOSS
      build.configTab:BuildModList()
      recalc()
    end

    local out = build.calcsTab.mainOutput
    for _, k in ipairs(KEYS) do result[k] = out[k] end
    result.class = build.spec.curClassName
    result.ascendancy = build.spec.curAscendClassName
    result.level = build.characterLevel
    result.mainSkill = mainSkillName()
    -- FullDPS solo cuenta las habilidades marcadas "Include in Full DPS"; si el autor no
    -- marcó ninguna, usamos el DPS combinado de la habilidad principal.
    if out.FullDPS and out.FullDPS > 0 then
      result.DPS, result.DPSSource = out.FullDPS, "FullDPS"
    else
      result.DPS, result.DPSSource = out.CombinedDPS or 0, "CombinedDPS"
    end
  end)
  if not ok then result.error = tostring(err) end
  io.stdout:write("@@RESULT@@", dkjson.encode(result), "\n")
  io.stdout:flush()
end

local paths = {}
if ARGS[1] == "--list" then
  for line in io.lines(ARGS[2]) do
    if line:match("%S") then paths[#paths + 1] = line end
  end
else
  for i = 1, #ARGS do paths[#paths + 1] = ARGS[i] end
end

if #paths == 0 then
  evaluate(nil)
else
  for _, p in ipairs(paths) do evaluate(p) end
end
