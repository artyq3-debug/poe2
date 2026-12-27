-- Fase 1 (cribado): para cada clase × habilidad principal genera una build con equipo
-- estándar, soportes elegidos por greedy y árbol greedy; después, para cada clase de
-- ascensión de esa clase, reparte los 8 puntos de ascensión por greedy y reajusta los
-- soportes. Devuelve una línea "@@RESULT@@{json}" por (ascensión, habilidad).
--
-- Uso (desde vendor/PathOfBuilding-PoE2/src):
--   luajit ../../../optimizer/screen.lua --skills                 → lista de habilidades candidatas
--   luajit ../../../optimizer/screen.lua --run trabajos.txt       → una línea "classId<TAB>gemId" por trabajo
--
-- Variables de entorno:
--   SCREEN_LEVEL   nivel del personaje (90)
--   SCREEN_LAMBDA  peso de la vida en el objetivo del árbol: ln(DPS) + λ·ln(Vida+ES)  (0.5)
--   SCREEN_SUPPORTS número de soportes (5)
--   SCREEN_LINEAGE 1 = incluir soportes de linaje (Lineage); por defecto no: son objetos
--                  raros y caros, se tratan como los únicos (fase 3)
--   POE2_BOSS      tipo de enemigo (Pinnacle)

local ARGS = { unpack(arg or {}) }
if not SCREEN_LIB_NOLOAD then dofile("HeadlessWrapper.lua") end
local dkjson = require("dkjson")

local LEVEL = tonumber(os.getenv("SCREEN_LEVEL") or "95")
local CHARGES = os.getenv("SCREEN_CHARGES") ~= "0"
local LAMBDA = tonumber(os.getenv("SCREEN_LAMBDA") or "0.5")
local N_SUPPORTS = tonumber(os.getenv("SCREEN_SUPPORTS") or "5")
local BOSS = os.getenv("POE2_BOSS") or "Pinnacle"
local LINEAGE = os.getenv("SCREEN_LINEAGE") == "1"
local MAX_DIST = 7          -- distancia máxima de los candidatos del árbol
local TOP_EXACT = 8         -- candidatos que se evalúan con el camino completo
local REFRESH_EVERY = 6     -- cada cuántas asignaciones se recalcula la tabla de ganancias
local SUPPORT_POOL = 15     -- soportes que pasan el precribado individual

local function now() return os.clock() end
local PROFILE = os.getenv("SCREEN_PROFILE") == "1"
local prof = {}
local function tick(label, t0)
  if PROFILE then prof[label] = (prof[label] or 0) + (now() - t0) end
  return now()
end

---------------------------------------------------------------------------
-- Datos estáticos
---------------------------------------------------------------------------
-- Defensa de la armadura estándar según los atributos de la clase.
local CLASS_DEF = {
  Witch = "Energy Shield", Sorceress = "Energy Shield", Ranger = "Evasion", Warrior = "Armour",
  Duelist = "Armour/Evasion", Mercenary = "Armour/Evasion", Huntress = "Armour/Evasion",
  Shadow = "Evasion/Energy Shield", Monk = "Evasion/Energy Shield", Druid = "Armour/Energy Shield",
}

-- Bases que no sirven como raro normal: ocultas, o con reglas propias (Absent Amulet: menos mods y variantes).
local function oddBase(b)
  local imp = b.implicit or ""
  return b.hidden or imp:match("Modifiers? allowed") or imp:match("{variant") or false
end
local function topBase(pred)
  local best
  for _, b in pairs(data.itemBases) do
    if pred(b) and not oddBase(b) and (not best or (b.req and b.req.level or 0) > (best.req and best.req.level or 0)
                    or ((b.req and b.req.level or 0) == (best.req and best.req.level or 0) and b.name < best.name)) then
      best = b
    end
  end
  return best
end

local function weaponBasesFor(ge)
  -- Devuelve las bases candidatas de arma para una habilidad (la mejor de cada tipo permitido).
  local out = {}
  local wt = ge.weaponTypes
  if not wt then
    for _, t in ipairs({ "Staff", "Wand", "Sceptre" }) do
      local b = topBase(function(b) return b.type == t and not b.subType end)
      if b then out[#out + 1] = b end
    end
    return out
  end
  for t in pairs(wt) do
    local b
    if t == "None" then
      b = nil
    elseif t == "Staff" then
      b = topBase(function(b) return b.type == "Staff" and b.subType == "Warstaff" end)
    else
      b = topBase(function(b) return b.type == t end)
    end
    if b then out[#out + 1] = b end
  end
  table.sort(out, function(a, b) return a.name < b.name end)
  return out
end

local function makeItem(text)
  local it = new("Item"):Item(text)
  it:BuildModList()
  return it
end

local STD_MODS = "+60 to maximum Life\n+17% to all Elemental Resistances"

local function equipStandardGear(className, weaponBase)
  local def = CLASS_DEF[className] or "Armour"
  local itemsTab = build.itemsTab
  for _, slot in ipairs({ "Helmet", "Body Armour", "Gloves", "Boots" }) do
    local b = topBase(function(b) return b.type == slot and b.subType == def end)
             or topBase(function(b) return b.type == slot end)
    itemsTab:AddItem(makeItem("Rarity: RARE\nEstandar\n" .. b.name .. "\n" .. STD_MODS))
  end
  for _, t in ipairs({ "Belt", "Amulet", "Ring", "Ring" }) do
    local b = topBase(function(b) return b.type == t end)
    itemsTab:AddItem(makeItem("Rarity: RARE\nEstandar\n" .. b.name .. "\n" .. STD_MODS))
  end
  if weaponBase then
    itemsTab:AddItem(makeItem("Rarity: NORMAL\n" .. weaponBase.name .. "\nQuality: 20"))
  end
  itemsTab:PopulateSlots()
end

---------------------------------------------------------------------------
-- Cálculo
---------------------------------------------------------------------------
local function fullRecalc()
  build.buildFlag = true
  runCallback("OnFrame")
end

-- HOOK: la fase 2 cambia el objetivo (full = sumar las habilidades que crean los soportes,
-- penalización por requisitos) sin duplicar el greedy del árbol y de los soportes.
local HOOK = { full = false, objective = nil }

-- Fracción de los usos en que sale la parte elegida de la habilidad (v.rate): PoB calcula «Final Strike» como si
-- todos los golpes fuesen el último de la serie.
local partRate = 1
-- DPS por segundo de la habilidad principal. En unas 90 habilidades (showAverage: Skyfall, Snap, Flameblast, Sunder…)
-- CombinedDPS de PoB no es por segundo sino el daño de UN uso, y además sin sangrado, veneno ni quemadura.
local function mainDps(out)
  local comb, avg = out.CombinedDPS or 0, out.AverageDamage or 0
  local dot = math.max(out.TotalDotDPS or 0, out.TotalDot or 0)
  local rate = out.HitSpeed or out.Speed or 0
  local m = math.max(1, out.CullMultiplier or 1) * (out.ReservationDpsMultiplier or 1)
  local imp = out.ImpaleDPS or 0
  local function same(a, b) return math.abs(a - b) <= 1e-3 * math.max(a, b) end
  if avg > 0 and comb > 0 and same(comb / m, avg + imp) and not same(comb / m, (out.TotalDPS or 0) + imp + dot) then
    -- Sin ritmo propio (se dispara sola): una vez por segundo, o por enfriamiento si es más largo.
    if rate <= 0 then return ((avg + imp) / math.max(1, out.Cooldown or 1) + dot) * m end
    return ((out.TotalDPS or 0) + imp * rate + dot) * m
  end
  return math.max(comb, dot)
end
local function dpsOf(out)
  local f = out.FullDPS
  -- Habilidades que solo se disparan al morir un enemigo (Bone Shrapnel, Fiery Death, Impending
  -- Doom…): PoB las cuenta como si salieran sin parar, pero contra un jefe no hay muertes. Se restan.
  if HOOK.full and HOOK.exclude and next(HOOK.exclude) and out.SkillDPS then
    f = 0
    for _, sk in ipairs(out.SkillDPS) do
      if not (HOOK.exclude[sk.name] or (sk.source and HOOK.exclude[sk.source])) then
        f = f + (sk.dps or 0) * (sk.count or 1)
      end
    end
  end
  -- La entrada de la habilidad principal en FullDPS no siempre coincide con su DPS normal: en
  -- Flameblast, Snap y Living Bomb sale 3–11 veces mayor (fases/acumulaciones). Se usa el menor.
  if HOOK.full and HOOK.mainName and out.SkillDPS and f then
    local mainPart = 0
    for _, sk in ipairs(out.SkillDPS) do
      if sk.name == HOOK.mainName or sk.source == HOOK.mainName then mainPart = mainPart + (sk.dps or 0) * (sk.count or 1) end
    end
    local comb = mainDps(out)
    if mainPart > comb * 1.05 then f = f - mainPart + comb end
  end
  -- FullDPS puede salir infinito o NaN (p. ej. Living Lightning: ritmo de disparo sin límite en PoB 0.26).
  if HOOK.full and f and f == f and f < 1e12 and f > 0 then return f * partRate end
  return mainDps(out) * partRate + (out.Minion and mainDps(out.Minion) or 0)
end

local function poolOf(out)
  return (out.Life or 0) + (out.EnergyShield or 0)
end

local function objective(out)
  if HOOK.objective then return HOOK.objective(out) end
  return math.log(dpsOf(out) + 1) + LAMBDA * math.log(poolOf(out) + 1)
end

local function mainGroup() return build.skillsTab.socketGroupList[1] end

local function mainActiveSkill()
  local g = mainGroup()
  return g and g.displaySkillList and (g.displaySkillList[g.mainActiveSkill or 1] or g.displaySkillList[1])
end

-- Una gema puede tener varias habilidades (tótem y su ataque) y cada una varias partes (Sandblast: Base y Sand
-- Disk). PoB muestra la primera; aquí se elige la que más daño hace y se guarda en el resultado (variant).
-- Partes que no salen en cada uso: el último golpe de una serie de N, contra un enemigo congelado (un jefe casi nunca
-- lo está), saliendo de sigilo o tras un bloqueo.
local PART_RATE = { ["Final Strike"] = 1 / 3, ["Third Strike"] = 1 / 3, ["Fourth Strike"] = 1 / 4, ["Vs Frozen"] = 0,
                    ["Ambushing"] = 0.25, ["Stealth"] = 0.25, ["Gladiator's Prowess/Explosion"] = 1 / 3,
                    ["Rapid Assault/Explosion"] = 1 / 3, ["Haemorrhage/Explosion"] = 1 / 3,
                    -- Contra un jefe: congelado casi nunca; aturdido fuerte cada ~15 s; hay que volver a poner el estado.
                    ["Tasalio's Charge/Implosion"] = 0, ["Tasalio's Charge/Explosion"] = 0, ["Snipe/Icy Blast"] = 0,
                    ["Snap/Cold"] = 0, ["Elemental Sundering/Cold"] = 0, ["Detonate Living/Explosion"] = 0,
                    ["Boneshatter/Shockwave"] = 1 / 15, ["Snap/Lightning"] = 0.5, ["Snap/Fire"] = 0.5,
                    ["Elemental Sundering/Fire"] = 0.5, ["Elemental Sundering/Lightning"] = 0.5,
                    ["Siphoning Strike/Shockwave"] = 0.5 }
local function applyVariant(v)
  partRate = v and v.rate or 1
  local g = mainGroup()
  if not (v and g and g.gemList[1]) then return end
  g.mainActiveSkill = v.skill
  g.gemList[1].statSet = g.gemList[1].statSet or {}
  g.gemList[1].statSet[v.effect] = v.set
end
-- Habilidades secundarias que solo salen al morir un enemigo: no cuentan contra un jefe.
local function onDeath(ge)
  local d = (ge.description or ""):lower()
  return d:match("slain") or d:match("on death") or d:match("when .-dies") or d:match("killing") or false
end
local function bestVariant()
  local g = mainGroup()
  local list = {}
  for k, act in ipairs(g and g.displaySkillList or {}) do
    local ge = act.activeEffect.grantedEffect
    local main = act.activeEffect.srcInstance == g.gemList[1]
    if (k == 1 or main) and not ge.support and (k == 1 or not onDeath(ge)) then
      for i, ss in ipairs(ge.statSets or {}) do list[#list + 1] = { skill = k, effect = ge.id, set = i, name = ge.name, label = ss.label } end
      if not ge.statSets or #ge.statSets == 0 then list[#list + 1] = { skill = k, effect = ge.id, set = 1, name = ge.name } end
    end
  end
  if #list <= 1 then return nil end
  local best, bestV
  local first = {}   -- DPS de la primera parte (golpes normales) de cada habilidad
  for _, v in ipairs(list) do
    applyVariant(v)
    fullRecalc()
    local d = dpsOf(build.calcsTab.mainOutput)
    local pr = PART_RATE[v.label or ""] or PART_RATE[v.name .. "/" .. tostring(v.label)]
    if v.set == 1 then first[v.effect] = pr and 0 or d end
    if pr and (v.set > 1 or v.name == "Snap") then
      -- El resto de los usos hacen el daño de la parte normal.
      v.rate = d > 0 and math.min(1, pr + (1 - pr) * math.min(1, (first[v.effect] or 0) / d)) or 0
      d = d * v.rate
    end
    if not bestV or d > bestV * 1.001 then best, bestV = v, d end
  end
  applyVariant(best)
  fullRecalc()
  return best
end
-- Habilidades que solo funcionan con dos armas iguales en las manos (Gladiator's Prowess).
local function needsDual(ge)
  return ge.skillTypes and ge.skillTypes[SkillType.DualWieldOnly] or false
end
-- Habilidades que golpean con el escudo: sin escudo no hacen nada.
local function needsShield(ge)
  for _, ss in ipairs(ge.statSets or {}) do if ss.baseFlags and ss.baseFlags.shieldAttack then return true end end
  return false
end

---------------------------------------------------------------------------
-- Soportes
---------------------------------------------------------------------------
local supportList
-- Soportes que añaden una condición de uso que PoB no descuenta: daría su daño gratis en cada golpe.
--   Zerphi's Infamy: 50 de Gloria por uso, y se gana el 5 % de la vida gastada (1.000 de vida por uso).
--   Meginord's Pride: 30 de Gloria. Garukhan's Resolve: 12 de combo. Hit and Run: moverse 10 m antes de cada uso.
--   Ambrosia II: gasta cargas del frasco de maná. Dauntless: llevar 1,5 s quieto.
local CONDITIONAL = { ["Zerphi's Infamy"] = true, ["Meginord's Pride"] = true, ["Garukhan's Resolve"] = true,
  ["Hit and Run"] = true, ["Ambrosia II"] = true, ["Ambrosia I"] = true, ["Dauntless"] = true }
local function allSupports()
  if supportList then return supportList end
  supportList = {}
  for id, g in pairs(data.gems) do
    local ge = g.grantedEffect
    if ge.support and not ge.fromItem and (LINEAGE or not g.tags.lineage) and not CONDITIONAL[g.name] then supportList[#supportList + 1] = g end
  end
  table.sort(supportList, function(a, b) return a.name < b.name end)
  return supportList
end

local function family(g)
  -- "Arcane Tempo II" y "Arcane Tempo I" no se pueden usar juntos.
  return (g.name:gsub("%s+[IVX]+$", ""))
end

local function gemEntry(g)
  return {
    level = g.naturalMaxLevel or 1, quality = 0, count = 1, enabled = true,
    enableGlobal1 = true, enableGlobal2 = true, gemId = g.id, nameSpec = g.name,
    skillId = g.grantedEffectId, gemData = g,
  }
end

local function setSupports(list)
  local group = mainGroup()
  for i = #group.gemList, 2, -1 do group.gemList[i] = nil end
  for i, g in ipairs(list) do group.gemList[i + 1] = gemEntry(g) end
  build.skillsTab:ProcessSocketGroup(group)
end

local FAST = { nodeAlloc = true, requirementsItems = true, requirementsGems = true, skipEHP = true }
-- En el árbol cambian los nodos pero no el equipo ni las gemas: se reutiliza lo demás.
local TREE_FAST = { requirementsItems = true, requirementsGems = true, skipEHP = true }

local function freshCalc()
  -- Solo el pase de calculadora (sin los pases MAIN y CALCS de la interfaz): ~3× más barato.
  return build.calcsTab.calcs.getMiscCalculator(build)
end

-- Soportes que crean otra habilidad (Doedre's Undoing → Dark Consequences): la lista de
-- habilidades del grupo solo se actualiza con un cálculo completo, y FullDPS la necesita.
local function grantsSkill(list)
  for _, g in ipairs(list) do if g.additionalGrantedEffectId1 then return true end end
  return false
end
local lastGrant = false
local function evalWithSupports(list)
  setSupports(list)
  if HOOK.full then
    local gr = grantsSkill(list)
    if gr or lastGrant then fullRecalc() end
    lastGrant = gr
  end
  local calcFunc = build.calcsTab:GetMiscCalculator()
  return objective(calcFunc(nil, HOOK.full, FAST))
end

local function chooseSupports(poolIn)
  -- Greedy: precribado individual, luego se llenan las ranuras una a una con el mejor.
  -- Con poolIn se salta el precribado y solo se reparte entre esos soportes.
  fullRecalc()
  local active = mainActiveSkill()
  if not active then return {}, 0, {} end
  local old = {}
  for i = 2, #mainGroup().gemList do old[#old + 1] = mainGroup().gemList[i].gemData end
  local cands = {}
  for _, g in ipairs(allSupports()) do
    if calcLib.canGrantedEffectSupportActiveSkill(g.grantedEffect, active) then cands[#cands + 1] = g end
  end
  local base = evalWithSupports({})
  local pool = {}
  if poolIn then
    for _, g in ipairs(poolIn) do
      if calcLib.canGrantedEffectSupportActiveSkill(g.grantedEffect, active) then pool[#pool + 1] = g end
    end
  else
    local single = {}
    for _, g in ipairs(cands) do single[#single + 1] = { g = g, v = evalWithSupports({ g }) - base } end
    table.sort(single, function(a, b) return a.v > b.v or (a.v == b.v and a.g.name < b.g.name) end)
    for i = 1, math.min(SUPPORT_POOL, #single) do
      if single[i].v > 0 then pool[#pool + 1] = single[i].g end
    end
  end
  local chosen, used = {}, {}
  local cur = base
  for _ = 1, N_SUPPORTS do
    local bestG, bestV
    for _, g in ipairs(pool) do
      if not used[family(g)] then
        local trial = { unpack(chosen) }
        trial[#trial + 1] = g
        local v = evalWithSupports(trial)
        if not bestV or v > bestV then bestG, bestV = g, v end
      end
    end
    if not bestG or bestV <= cur then break end
    chosen[#chosen + 1] = bestG
    used[family(bestG)] = true
    cur = bestV
  end
  -- Los que ya llevaba compiten con los nuevos, y se prueba a cambiar uno a uno (hay soportes que solo valen juntos).
  if #old > 0 then
    local v = evalWithSupports(old)
    if v > cur + 1e-6 then chosen, cur = old, v end
    local moved = true
    for _ = 1, 2 do
      if not moved then break end
      moved = false
      for i = 1, #chosen do
        local fam = {}
        for k, g in ipairs(chosen) do if k ~= i then fam[family(g)] = true end end
        for _, g in ipairs(pool) do
          if g ~= chosen[i] and not fam[family(g)] then
            local trial = { unpack(chosen) }
            trial[i] = g
            local v2 = evalWithSupports(trial)
            if v2 > cur + 1e-4 then chosen, cur, moved = trial, v2, true end
          end
        end
      end
    end
  end
  setSupports(chosen)
  fullRecalc()
  return chosen, #cands, pool
end

---------------------------------------------------------------------------
-- Árbol
---------------------------------------------------------------------------
local function treeBudget()
  return LEVEL - 1 + build.acts[build.maxActs].questPoints
end

local function usedPoints()
  local used = build.spec:CountAllocNodes()
  return used
end

-- CAND.sockets: los huecos de joya cuentan como nodos (la fase 2 pone una joya de prueba en cada hueco).
local CAND = { sockets = false }
local function nodeKey(n)
  if n.type == "Socket" then return "socket|" .. n.id end
  return (n.modKey or "") .. "|" .. n.type
end
local function candidateOK(node)
  if node.alloc or node.isQuestReward or node.ascendancyName or not node.path or node.isMultipleChoiceOption or node.containJewelSocket then
    return false
  end
  if node.type == "Socket" then return CAND.sockets end
  return node.modKey and node.modKey ~= ""
end

local function pathSet(node)
  local s = {}
  for _, n in ipairs(node.path) do s[n] = true end
  return s
end

local function greedyTree()
  local budget = treeBudget()
  local spec = build.spec
  local gainCache, sinceRefresh, nRefresh = {}, REFRESH_EVERY, 0
  local evals = 0
  while true do
    local remaining = budget - usedPoints()
    if remaining <= 0 then break end
    -- Los puntos que quedan pasarán por nodos de atributo (~1 de cada 3): no se gastan puntos solo en atributos.
    if HOOK.attrSlack then HOOK.attrSlack = 5 * 0.3 * remaining end
    local calcFunc0, baseOut = freshCalc()
    local calcFunc = function(o) return calcFunc0(o, HOOK.full, TREE_FAST) end
    local baseObj = objective(baseOut)
    if sinceRefresh >= REFRESH_EVERY then
      -- Los nodos que no aportaban nada solo se vuelven a medir una de cada tres veces.
      nRefresh = nRefresh + 1
      local keep = {}
      if nRefresh % 3 ~= 0 then for k, g in pairs(gainCache) do if math.abs(g) < 1e-6 then keep[k] = g end end end
      gainCache, sinceRefresh = keep, 0
    end
    -- Ganancia de cada nodo por separado (caché por modKey; se refresca cada pocas asignaciones).
    local cands = {}
    for _, node in pairs(spec.nodes) do
      if candidateOK(node) and #node.path <= math.min(MAX_DIST, remaining) then
        local key = nodeKey(node)
        local g = gainCache[key]
        if not g then
          g = objective(calcFunc({ addNodes = { [node] = true } })) - baseObj
          gainCache[key] = g
          evals = evals + 1
        end
        cands[#cands + 1] = node
      end
    end
    if #cands == 0 then break end
    -- Estimación aditiva del camino entero; los mejores se evalúan exactos.
    local est = {}
    for _, node in ipairs(cands) do
      local s = 0
      for _, n in ipairs(node.path) do
        local g = gainCache[nodeKey(n)]
        if g and g > 0 then s = s + g end
      end
      est[#est + 1] = { node = node, v = s / #node.path }
    end
    table.sort(est, function(a, b) return a.v > b.v or (a.v == b.v and a.node.id < b.node.id) end)
    local bestNode, bestV
    for i = 1, math.min(TOP_EXACT, #est) do
      local node = est[i].node
      local v = (objective(calcFunc({ addNodes = pathSet(node) })) - baseObj) / #node.path
      evals = evals + 1
      if not bestV or v > bestV then bestNode, bestV = node, v end
    end
    if bestV <= 0 then
      -- nada de lo cercano suma: con la caché vieja se refresca una vez; si sigue igual, se acaba
      if sinceRefresh == 0 then break end
      sinceRefresh = REFRESH_EVERY
    else
      spec:AllocNode(bestNode)
      sinceRefresh = sinceRefresh + 1
    end
  end
  fullRecalc()
  return evals
end

-- Guardar y volver a poner un árbol entero (con los atributos elegidos en cada nodo).
local function saveTree()
  local t = { nodes = {}, attr = HOOK.nodeAttrs() }
  -- Los que regala un objeto (ungüento, huecos de Voices) no son del árbol: vuelven solos con el objeto.
  for id, n in pairs(build.spec.allocNodes) do if not n.isGrantedPassive then t.nodes[id] = true end end
  return t
end
local function loadTree(t)
  local spec = build.spec
  local keep = {}
  for id, n in pairs(spec.allocNodes) do if not n.isGrantedPassive then keep[#keep + 1] = id end end
  for _, id in ipairs(keep) do
    if not t.nodes[id] then spec.nodes[id].alloc = false; spec.allocNodes[id] = nil end
  end
  for id in pairs(t.nodes) do
    local a = t.attr[tostring(id)]
    if a then spec:SwitchAttributeNode(id, a) end
    local n = spec.nodes[id]
    if n then n.alloc = true; n.isGrantedPassive, n.isFreeAllocate = nil, nil; spec.allocNodes[id] = n end
  end
  spec:BuildAllDependsAndPaths()
  fullRecalc()
end
-- Reparte los nodos de atributo entre Fuerza, Destreza e Inteligencia según lo que falte para llevar equipo y gemas;
-- lo que sobre va al atributo que más sube el objetivo.
local ATTR = { "Str", "Dex", "Int" }
local function balanceAttrs()
  local spec = build.spec
  local function shift(from, to, k)
    local ids = {}
    for id, a in pairs(HOOK.nodeAttrs()) do if a == from then ids[#ids + 1] = tonumber(id) end end
    table.sort(ids)
    local n = 0
    for i = 1, math.min(k, #ids) do
      spec:SwitchAttributeNode(ids[i], to)
      local nd = spec.nodes[ids[i]]
      nd.alloc = true; spec.allocNodes[ids[i]] = nd
      n = n + 1
    end
    if n > 0 then spec:BuildAllDependsAndPaths(); fullRecalc() end
    return n
  end
  local slack = HOOK.attrSlack
  HOOK.attrSlack = nil
  for _ = 1, 8 do
    local o, need, give = build.calcsTab.mainOutput
    for i, a in ipairs(ATTR) do
      local d = (o[a] or 0) - (o["Req" .. a] or 0)
      if d < 0 and (not need or d < need.d) then need = { i = i, d = d } end
      if d >= 5 and (not give or d > give.d) then give = { i = i, d = d } end
    end
    if not need or not give then break end
    if shift(give.i, need.i, math.ceil(math.min(-need.d, give.d) / 5)) == 0 then break end
  end
  local cur = objective(build.calcsTab.mainOutput)
  for _, k in ipairs({ 8, 3 }) do
    local best = { v = cur }
    local t0 = saveTree()
    for from = 1, 3 do for to = 1, 3 do if from ~= to then
      if shift(from, to, k) > 0 then
        local v = objective(build.calcsTab.mainOutput)
        if v > best.v + 1e-4 then best = { v = v, t = saveTree() } end
        loadTree(t0)
      end
    end end end
    if best.t then loadTree(best.t); cur = best.v end
  end
  HOOK.attrSlack = slack
end
-- Podar y volver a crecer: se quitan las ramas que menos dan por punto y se reparten esos puntos otra vez con el equipo
-- actual. Mejor (y más barato) que rehacer el árbol de cero, que se perdía buscando atributos.
local function refineTree(locked, sizes)
  local spec = build.spec
  local bestT, bestV
  local tc = os.clock()
  local function dbg(m) if os.getenv("DBG") then io.stderr:write(string.format("REF %-8s %.1f s obj %.3f\n", m, os.clock() - tc, objective(build.calcsTab.mainOutput))) end tc = os.clock() end
  local function check()
    balanceAttrs()
    dbg("atributos")
    local v = objective(build.calcsTab.mainOutput)
    if usedPoints() > treeBudget() then return false end   -- árbol del cribado + nodo forzado: sobran puntos
    if not bestV or v > bestV + 1e-4 then bestT, bestV = saveTree(), v return true end
  end
  HOOK.attrSlack = nil
  fullRecalc()
  check()
  for _, size in ipairs(sizes) do
    size = size + math.max(0, usedPoints() - treeBudget())
    local calcFunc0, baseOut = freshCalc()
    local base = objective(baseOut)
    local l = {}
    for _, n in pairs(spec.allocNodes) do
      if not n.ascendancyName and n.type ~= "ClassStart" and n.depends and #n.depends > 0 and #n.depends <= 9 then
        local set, ok, k = {}, true, 0
        for _, d in ipairs(n.depends) do
          set[d] = true; k = k + 1
          if locked[d.id] or d.isFreeAllocate or d.ascendancyName or d.isQuestReward then ok = false end
        end
        if ok then
          local v = base - objective(calcFunc0({ removeNodes = set }, true, TREE_FAST))
          l[#l + 1] = { n = n, v = v / k, k = k }
        end
      end
    end
    table.sort(l, function(a, b) return a.v < b.v or (a.v == b.v and a.n.id < b.n.id) end)
    local gone = 0
    for _, e in ipairs(l) do
      if gone >= size then break end
      if e.n.alloc and gone + e.k <= size + 3 then
        local d = {}
        for _, x in ipairs(e.n.depends) do d[#d + 1] = x end
        for _, x in ipairs(d) do
          if x.alloc then
            spec.hashOverrides[x.id] = nil
            x.alloc = false; spec.allocNodes[x.id] = nil; gone = gone + 1
          end
        end
      end
    end
    spec:BuildAllDependsAndPaths()
    -- Un nodo fijo con dos caminos puede quedarse sin ninguno: se vuelve a poner antes de repartir puntos.
    for id in pairs(locked) do
      local n = spec.nodes[id]
      if n and not n.alloc and n.path then spec:AllocNode(n) end
    end
    fullRecalc()
    dbg("poda " .. gone)
    HOOK.attrSlack = 0
    local ev = greedyTree()
    HOOK.attrSlack = nil
    dbg("crece " .. ev)
    if not check() and bestT then loadTree(bestT) end
  end
  if bestT then loadTree(bestT) end
  return bestV
end

local function greedyAscendancy()
  local spec = build.spec
  local evals = 0
  for _ = 1, 8 do
    local _, ascUsed = spec:CountAllocNodes()
    if ascUsed >= 8 then break end
    local calcFunc0, baseOut = freshCalc()
    local calcFunc = function(o) return calcFunc0(o, HOOK.full, TREE_FAST) end
    local baseObj = objective(baseOut)
    local bestNode, bestV
    for _, node in pairs(spec.nodes) do
      if not node.alloc and node.ascendancyName == spec.curAscendClassName and node.path
         and not node.isAscendancyStart and #node.path <= 8 - ascUsed then
        local v = (objective(calcFunc({ addNodes = pathSet(node) })) - baseObj) / #node.path
        evals = evals + 1
        if not bestV or v > bestV or (v == bestV and node.id < bestNode.id) then bestNode, bestV = node, v end
      end
    end
    if not bestNode then break end
    spec:AllocNode(bestNode)
  end
  fullRecalc()
  return evals
end

---------------------------------------------------------------------------
-- Construcción de una build
---------------------------------------------------------------------------
-- Habilidades que da un único (en PoB 0.27 marcadas fromItem: Guillotine → Apron of Emiran, Siege of Sands →
-- Elysium, Anchor Drop → Tidebreaker…): se lleva ese único en su ranura y la gema al nivel que da el objeto.
local GRANT
local GRANT_SLOT = { Helmet = "Helmet", ["Body Armour"] = "Body Armour", Gloves = "Gloves", Boots = "Boots",
  Belt = "Belt", Amulet = "Amulet", Ring = "Ring 1", Shield = "Weapon 2", Quiver = "Weapon 2", Focus = "Weapon 2",
  Buckler = "Weapon 2" }
local function grantSlot(it)
  if it.base.weapon then return "Weapon 1" end
  return GRANT_SLOT[it.base.type]
end
local function grantFor(gem)
  if not (gem and gem.grantedEffect and gem.grantedEffect.fromItem) then return nil end
  if not GRANT then
    GRANT = {}
    local list = {}
    for _, it in pairs(main.uniqueDB.list) do if it.title and it.base then list[#list + 1] = it end end
    table.sort(list, function(a, b) return a.title < b.title end)
    for _, it in ipairs(list) do
      for _, gs in ipairs(it.grantedSkills or {}) do
        if gs.skillId and not GRANT[gs.skillId] and grantSlot(it) then
          GRANT[gs.skillId] = { item = it, level = gs.level, slot = grantSlot(it), title = it.title }
        end
      end
    end
  end
  return GRANT[gem.grantedEffect.id]
end

-- Configuración de PoB con las reglas públicas de poe.ninja (https://poe.ninja/docs/pob-rules-poe2, leídas el 26-12-2026).
-- Lo que depende de tener una fuente (rabia, marchitar, exposición, debilidad crítica) solo cuenta si la build la tiene.
local patchedConfig
local function applyConfig()
  local inp = build.configTab.input
  if not patchedConfig then
    patchedConfig = true
    local need = { multiplierWitheredStackCount = "CanWither", conditionEnemyCriticalWeakness = "ApplyCriticalWeakness" }
    for i = 1, 60 do
      local name, list = debug.getupvalue(build.configTab.BuildModList, i)
      if not name then break end
      if name == "varList" then
        for _, v in ipairs(list) do
          if v.var == "multiplierWitheredStackCount" then
            v.apply = function(val, modList, enemyModList)
              enemyModList:NewMod("Multiplier:WitheredStack", "BASE", math.max(math.min(val, 10), 0), "Config",
                { type = "Condition", var = "Effective" }, { type = "ActorCondition", actor = "enemy", var = "CanWither" })
            end
          end
        end
      end
    end
  end
  inp.multiplierRage = 1000                -- PoB la limita a la máxima, y solo si algo la genera (CanGainRage)
  inp.multiplierWitheredStackCount = 10
  inp.bannerPlanted, inp.bannerValour = true, 50
  inp.conditionBeenHitRecently, inp.conditionCritRecently = true, true
  inp.conditionEnemyBleeding, inp.conditionEnemyChilled, inp.conditionEnemyIgnited = true, true, true
  inp.multiplierNearbyEnemies, inp.multiplierNearbyRareOrUniqueEnemies = 1, 1
  inp.conditionEnemyFireExposure, inp.conditionEnemyColdExposure, inp.conditionEnemyLightningExposure = true, true, true
end

local function newBase(classId, gem, weaponBase)
  partRate = 1
  newBuild()
  build.spec:SelectClass(classId)
  build.characterLevel = LEVEL
  build.characterLevelAutoMode = false
  build.configTab.input.enemyIsBoss = BOSS
  -- Recompensas permanentes de la campaña de la 1.0 (PoB no las pone solo; sin las de elegir).
  build.configTab.input.customMods = "+100 to Spirit\n+10% to all Elemental Resistances\n+20 to maximum Life\n"
    .. "5% increased maximum Life\n5% increased maximum Mana"
  if CHARGES then
    -- Cargas de frenesí, poder y aguante al máximo: lo normal en endgame y como mide poe.ninja.
    build.configTab.input.useFrenzyCharges = true
    build.configTab.input.usePowerCharges = true
    build.configTab.input.useEnduranceCharges = true
  end
  applyConfig()
  build.configTab:BuildModList()
  local gr = grantFor(gem)
  if gr and gr.slot == "Weapon 1" then weaponBase = gr.item.base end
  equipStandardGear(build.spec.curClassName, weaponBase)
  if gr then
    local it = makeItem(gr.item.raw)
    build.itemsTab:AddItem(it, true)
    build.itemsTab.slots[gr.slot]:SetSelItemId(it.id)
    build.itemsTab:PopulateSlots()
  end
  if needsDual(gem.grantedEffect) and weaponBase and not gr then
    local it = makeItem("Rarity: NORMAL\n" .. weaponBase.name .. "\nQuality: 20")
    build.itemsTab:AddItem(it, true)
    build.itemsTab.slots["Weapon 2"]:SetSelItemId(it.id)
    build.itemsTab:PopulateSlots()
  end
  if needsShield(gem.grantedEffect) and not (gr and gr.slot == "Weapon 2") then
    local sb = topBase(function(b) return b.tags and b.tags.shield and (b.armour and b.armour.ArmourBase or b.armour and b.armour.ArmourMin) end)
      or topBase(function(b) return b.tags and b.tags.shield end)
    if sb then
      local itemShield = makeItem("Rarity: NORMAL\n" .. sb.name .. "\nQuality: 20")
      build.itemsTab:AddItem(itemShield, true)
      build.itemsTab.slots["Weapon 2"]:SetSelItemId(itemShield.id)
      build.itemsTab:PopulateSlots()
    end
  end
  -- Atributo de los nodos de atributo: el principal de la gema.
  local attr = 1
  if (gem.reqDex or 0) > (gem.reqStr or 0) and (gem.reqDex or 0) >= (gem.reqInt or 0) then attr = 2
  elseif (gem.reqInt or 0) > (gem.reqStr or 0) and (gem.reqInt or 0) > (gem.reqDex or 0) then attr = 3 end
  build.spec.attributeIndex = attr
  -- Grupo creado a mano (pegarlo como texto falla con nombres con comas, p. ej. los djinn).
  local e = gemEntry(gem)
  e.level, e.quality = gem.naturalMaxLevel or 20, 20
  if gr then e.level, e.quality = gr.level or e.level, 0 end
  local group = { label = "", enabled = true, gemList = { e } }
  table.insert(build.skillsTab.socketGroupList, group)
  build.skillsTab:ProcessSocketGroup(group)
  build.mainSocketGroup = 1
  fullRecalc()
end

local function finalStats()
  fullRecalc()
  local out = build.calcsTab.mainOutput
  return {
    DPS = dpsOf(out), TotalDPS = out.TotalDPS, TotalDot = out.TotalDot, MinionDPS = out.Minion and mainDps(out.Minion),
    Life = out.Life, EnergyShield = out.EnergyShield, Armour = out.Armour, Evasion = out.Evasion,
    TotalEHP = out.TotalEHP, FireResist = out.FireResist, ColdResist = out.ColdResist,
    LightningResist = out.LightningResist, ChaosResist = out.ChaosResist,
    PhysMaxHit = out.PhysicalMaximumHitTaken, FireMaxHit = out.FireMaximumHitTaken,
    ColdMaxHit = out.ColdMaximumHitTaken, LightningMaxHit = out.LightningMaximumHitTaken,
    ChaosMaxHit = out.ChaosMaximumHitTaken, EvadeChance = out.EvadeChance, BlockChance = out.EffectiveBlockChance,
  }
end

local function allocatedIds(ascOnly)
  local ids = {}
  for id, node in pairs(build.spec.allocNodes) do
    if (node.ascendancyName ~= nil) == ascOnly and not node.isGrantedPassive then ids[#ids + 1] = id end
  end
  table.sort(ids)
  return ids
end

-- Atributo elegido en cada nodo de atributo asignado ({"id": 1 Fuerza | 2 Destreza | 3 Inteligencia}).
local function nodeAttrs()
  local t = {}
  for id, node in pairs(build.spec.allocNodes) do
    if node.isAttribute then
      for i, o in ipairs((build.spec.tree.nodes[id] or {}).options or {}) do
        if o.name == node.dn then t[tostring(id)] = i end
      end
    end
  end
  return t
end

HOOK.nodeAttrs = nodeAttrs

local function names(list)
  local t = {}
  for i, g in ipairs(list) do t[i] = g.name end
  return t
end

local function emit(r)
  io.stdout:write("@@RESULT@@", dkjson.encode(r), "\n")
  io.stdout:flush()
end

local function runJob(classId, gemId, onlyAsc, forceNode)
  -- onlyAsc/forceNode: fase 1b, habilidades que da un nodo de ascensión; solo se evalúan en
  -- esa ascensión y con ese nodo asignado antes del greedy.
  local gem = data.gems[gemId]
  local t0 = now()
  local cls = build.spec.tree.classes[classId]
  -- 1) Arma: la base que más objetivo da sin árbol ni soportes.
  local bestW, bestObj, variant
  local wbases = weaponBasesFor(gem.grantedEffect)
  local gr = grantFor(gem)
  if gr and gr.slot == "Weapon 1" then wbases = { gr.item.base } end
  if gr and gr.slot == "Weapon 2" then
    -- el único va en la mano secundaria: solo armas compatibles (arco con carcaj, una mano con lo demás)
    local ok = {}
    local quiver = gr.item.base.type == "Quiver"
    for _, wb in ipairs(wbases) do
      if (quiver and wb.type == "Bow") or (not quiver and wb.tags and wb.tags.onehand) then ok[#ok + 1] = wb end
    end
    if #ok == 0 and not quiver then
      ok[1] = topBase(function(b) return b.type == "Sceptre" end)
    elseif #ok == 0 then
      ok[1] = topBase(function(b) return b.type == "Bow" end)
    end
    wbases = ok
  end
  if needsShield(gem.grantedEffect) or needsDual(gem.grantedEffect) then
    local ok = {}
    for _, wb in ipairs(wbases) do if wb.tags and wb.tags.onehand then ok[#ok + 1] = wb end end
    wbases = #ok > 0 and ok or { topBase(function(b) return b.type == "One Hand Mace" end) }
  end
  if #wbases == 0 then wbases = { false } end
  for _, wb in ipairs(wbases) do
    newBase(classId, gem, wb or nil)
    local v = bestVariant()
    local o = objective(build.calcsTab.mainOutput)
    if not bestObj or o > bestObj then bestW, bestObj, variant = wb, o, v end
  end
  local tp = tick("arma", t0)
  newBase(classId, gem, bestW or nil)
  applyVariant(variant)
  fullRecalc()
  if dpsOf(build.calcsTab.mainOutput) <= 0 then
    emit({ classId = classId, class = cls.name, gem = gem.name, gemId = gemId, error = "sin daño" })
    return
  end
  -- 2) Soportes sin árbol, 3) árbol greedy, 4) soportes otra vez con el árbol.
  local sup, nCands, supPool = chooseSupports()
  if variant then variant = bestVariant() end  -- con soportes puede ganar otra parte de la habilidad
  tp = tick("soportes1", tp)
  local treeEvals = greedyTree()
  tp = tick("arbol", tp)
  sup, _, supPool = chooseSupports()
  tp = tick("soportes2", tp)
  local treeIds = allocatedIds(false)
  local tClass = now() - t0
  -- 5) Por cada ascensión: puntos de ascensión greedy y reajuste de soportes.
  for ascId, asc in pairs(cls.classes) do
    if ascId ~= 0 and (not onlyAsc or ascId == onlyAsc) then
      local t1 = now()
      build.spec:SelectAscendClass(ascId)
      build.spec:BuildAllDependsAndPaths()
      if forceNode then
        build.spec:AllocNode(build.spec.nodes[forceNode])
        build.spec:BuildAllDependsAndPaths()
      end
      setSupports(sup)
      local ta = now()
      local ascEvals = greedyAscendancy()
      ta = tick("ascension", ta)
      local supA = chooseSupports(supPool)
      ta = tick("soportesAsc", ta)
      local st = finalStats()
      ta = tick("final", ta)
      local r = {
        classId = classId, class = cls.name, ascendancy = asc.name, gem = gem.name, gemId = gemId,
        tags = gem.tagString, weapon = bestW and bestW.name or "ninguna", supports = names(supA),
        variant = variant, nodeAttr = nodeAttrs(), level = LEVEL, lambda = LAMBDA, boss = BOSS,
        treePoints = #treeIds, tree = treeIds, ascNodes = allocatedIds(true),
        supportCandidates = nCands, treeEvals = treeEvals, ascEvals = ascEvals,
        secondsClass = tClass, secondsAsc = now() - t1, grantedBy = forceNode and build.spec.nodes[forceNode].dn,
        job = forceNode and (classId .. "\t" .. gemId .. "\t" .. onlyAsc .. "\t" .. forceNode) or nil,
      }
      for k, v in pairs(st) do r[k] = v end
      emit(r)
      -- Deshacer la ascensión para la siguiente.
      for id, node in pairs(build.spec.allocNodes) do
        if node.ascendancyName then node.alloc = false; build.spec.allocNodes[id] = nil end
      end
      build.spec:SelectAscendClass(0)
      build.spec:BuildAllDependsAndPaths()
      setSupports(sup)
    end
  end
end

---------------------------------------------------------------------------
-- Inspección: reconstruye una fila del cribado y vuelca lo que supone PoB
---------------------------------------------------------------------------
local function gemByName(name)
  local best
  for _, g in pairs(data.gems) do
    if g.name == name and (not best or best.grantedEffect.fromItem) then best = g end
  end
  return best
end

local function rebuildRow(r)
  local gem = data.gems[r.gemId]
  local wb = r.weapon ~= "ninguna" and topBase(function(b) return b.name == r.weapon end) or nil
  newBase(r.classId, gem, wb)
  applyVariant(r.variant)
  local spec = build.spec
  -- Igual que PassiveSpec:AllocNode: los nodos de atributo toman el atributo elegido y los de
  -- variante la primera opción; si no, darían otros stats que en el cribado.
  local function allocRaw(id)
    local n = spec.nodes[id]
    if not n or n.alloc then return end
    if n.isAttribute then
      spec:SwitchAttributeNode(id, (r.nodeAttr or {})[tostring(id)] or spec.attributeIndex or 1)
    elseif n.isMultipleChoiceVariant and not spec.hashOverrides[id] then
      spec:SwitchVariantNode(id, n.options[1].effectId)
    end
    n = spec.nodes[id]
    n.alloc = true
    spec.allocNodes[id] = n
  end
  local drop = {}
  for _, nm in ipairs(r.dropNodeNames or {}) do drop[nm] = true end
  for _, id in ipairs(r.tree or {}) do allocRaw(id) end
  local cls = spec.tree.classes[r.classId]
  for ascId, asc in pairs(cls.classes) do
    if asc.name == r.ascendancy then spec:SelectAscendClass(ascId) end
  end
  for _, id in ipairs(r.ascNodes or {}) do
    local n = spec.nodes[id]
    if not (n and drop[n.dn]) then allocRaw(id) end
  end
  spec:BuildAllDependsAndPaths()
  local sup = {}
  for _, nm in ipairs(r.supports or {}) do if not CONDITIONAL[nm] then sup[#sup + 1] = gemByName(nm) end end
  setSupports(sup)
  for k, v in pairs(r.config or {}) do build.configTab.input[k] = v end
  build.configTab:BuildModList()
  fullRecalc()
end

local INSPECT_KEYS = {
  "CombinedDPS", "TotalDPS", "TotalDot", "BleedDPS", "PoisonDPS", "IgniteDPS", "AverageHit", "AverageDamage",
  "Speed", "HitSpeed", "HitChance", "CritChance", "ProjectileCount", "PoisonStacks", "BleedStacks",
  "PoisonDuration", "BleedDuration", "IgniteDuration", "Duration", "WithBleedDPS", "WithPoisonDPS",
  "Life", "EnergyShield", "Mana", "TotalEHP", "PhysicalMaximumHitTaken", "FireMaximumHitTaken",
  "ColdMaximumHitTaken", "LightningMaximumHitTaken", "ChaosMaximumHitTaken", "LifeUnreserved",
  "LifeRecoverable", "EnergyShieldRecoveryCap", "PhysicalTakenHitMult", "ehpSectionAnySpecificTypes",
  "FrenzyCharges", "FrenzyChargesMax", "PowerCharges", "PowerChargesMax", "EnduranceCharges",
  "EnduranceChargesMax", "Glory", "MaximumGlory", "TotalDotDPS", "TotalPoisonDPS", "ManaCost", "LifeCost", "AreaOfEffectRadius", "HitTime", "Time", "EHPSurvivalTime", "LifeLossLostOverTime",
}

-- Lo que necesita optimizer/realistic.py para el uso real contra un jefe (Gloria, cadáveres, lluvia…).
local function realismDetail(gemId, out)
  local d = { gem = data.gems[gemId].name }
  for _, k in ipairs({ "CombinedDPS", "TotalDPS", "BleedDPS", "PoisonDPS", "IgniteDPS", "Speed", "HitSpeed", "BleedDuration",
                       "PoisonDuration", "IgniteDuration", "AreaOfEffectRadius" }) do
    if type(out[k]) == "number" then d[k] = out[k] end
  end
  d.CombinedDPS = mainDps(out)
  local cs, ge = {}, data.gems[gemId].grantedEffect
  for _, st in ipairs(ge.statSets and ge.statSets[1] and ge.statSets[1].constantStats or {}) do
    if st[1]:match("glory") or st[1]:match("corpse") or st[1]:match("rain") or st[1]:match("secondary_area") then cs[st[1]] = st[2] end
  end
  d.skillStats = cs
  local act = mainActiveSkill()
  d.explodeCorpse = act and act.skillData and act.skillData.explodeCorpse or nil
  return d
end

local function inspectRow(r)
  rebuildRow(r)
  local out = build.calcsTab.mainOutput
  local res = { ascendancy = r.ascendancy, gem = r.gem, gemId = r.gemId, classId = r.classId, label = r.label,
                config = r.config, grantedBy = r.grantedBy }
  for _, k in ipairs(INSPECT_KEYS) do
    if type(out[k]) ~= "table" then res[k] = out[k] end
  end
  res.CombinedDPS = mainDps(out)
  -- Multiplicadores y condiciones relevantes del modDB del jugador.
  local db = build.calcsTab.mainEnv and build.calcsTab.mainEnv.player.modDB
  if db then
    local mult = {}
    for _, nm in ipairs({ "FrenzyCharge", "PowerCharge", "EnduranceCharge", "RemovableFrenzyCharge",
                          "RemovablePowerCharge", "RemovableEnduranceCharge", "Glory" }) do
      mult[nm] = db:GetMultiplier(nm)
    end
    res.multipliers = mult
  end
  -- Nodos de ascensión asignados (texto) para revisar a mano.
  local asc = {}
  for _, id in ipairs(r.ascNodes or {}) do
    local n = build.spec.nodes[id]
    if n and n.dn and not n.isAscendancyStart then asc[#asc + 1] = n.dn .. ": " .. table.concat(n.sd or {}, " / ") end
  end
  res.ascNodeText = asc
  -- Partes de la habilidad (statSets) y su DPS.
  local active = mainActiveSkill()
  if active then
    res.skillFlags = {}
    for k, v in pairs(active.skillFlags or {}) do if v == true then res.skillFlags[#res.skillFlags + 1] = k end end
    table.sort(res.skillFlags)
  end
  -- Datos para el informe visual y para la corrección de habilidades condicionadas.
  local o = out.MainHand or out
  res.CritMultiplier = o.CritMultiplier or out.CritMultiplier
  local types = {}
  for _, t in ipairs({ "Physical", "Fire", "Cold", "Lightning", "Chaos" }) do
    local v = o[t .. "HitAverage"] or out[t .. "HitAverage"]
    if v and v > 0 then types[t] = v end
  end
  res.hitByType = types
  local nodes = { keystones = {}, notables = {}, ascNotables = {} }
  for id, n in pairs(build.spec.allocNodes) do
    if n.type == "Keystone" then nodes.keystones[#nodes.keystones + 1] = id
    elseif n.type == "Notable" and n.ascendancyName then nodes.ascNotables[#nodes.ascNotables + 1] = id
    elseif n.type == "Notable" then nodes.notables[#nodes.notables + 1] = id end
  end
  for _, l in pairs(nodes) do table.sort(l) end
  res.nodes = nodes
  local gem = data.gems[r.gemId]
  local cs = {}
  for _, st in ipairs(gem.grantedEffect.statSets and gem.grantedEffect.statSets[1]
                      and gem.grantedEffect.statSets[1].constantStats or {}) do
    if st[1]:match("glory") or st[1]:match("corpse") or st[1]:match("rain") or st[1]:match("secondary_area") then
      cs[st[1]] = st[2]
    end
  end
  res.skillStats = cs
  local act = mainActiveSkill()
  res.explodeCorpse = act and act.skillData and act.skillData.explodeCorpse or nil
  -- Fallo de PoB 0.26: con "X% of Life Loss from Hits is prevented" (Grasping Wounds de Blood Mage)
  -- la simulación del EHP no llega a matar al personaje (la vida tiende a 1) y TotalEHP sale con el
  -- tope de iteraciones (~208.000). El daño prevenido se pierde igual en 4 s, así que para el EHP
  -- se usa la build sin ese nodo (conservador; el golpe máximo real es algo mayor).
  if (res.TotalEHP or 0) > 20 * ((res.Life or 0) + (res.EnergyShield or 0)) and not r.dropNodeNames then
    local bad = {}
    for _, id in ipairs(r.ascNodes or {}) do
      local n = build.spec.nodes[id]
      for _, line in ipairs(n and n.sd or {}) do
        if line:match("of Life Loss from Hits is prevented") then bad[#bad + 1] = n.dn end
      end
    end
    if #bad > 0 then
      local r2 = {}
      for k, v in pairs(r) do r2[k] = v end
      r2.dropNodeNames = bad
      rebuildRow(r2)
      local o2 = build.calcsTab.mainOutput
      res.TotalEHPPoB = res.TotalEHP
      res.TotalEHP = o2.TotalEHP
      res.ehpNote = "EHP sin " .. table.concat(bad, ", ") .. " (fallo de PoB con la vida prevenida)"
      rebuildRow(r)
    end
  end
  -- Desglose del EHP (sección de PoB): qué limita el golpe máximo.
  if r.ehpDetail then
    local keys = {}
    for k, v in pairs(out) do
      if type(v) == "number" and (k:match("MaximumHitTaken") or k:match("EHP") or k:match("^Life")
         or k:match("Guard") or k:match("Ward") or k:match("Recoup") or k:match("Pool") or k:match("Sacrific")
         or k:match("Mind") or k:match("Aegis") or k:match("Overkill")) then keys[k] = v end
    end
    res.ehp = keys
  end
  return res
end

---------------------------------------------------------------------------
-- Modos
---------------------------------------------------------------------------
if SCREEN_LIB then
  -- Modo librería (optimizer/phase2.lua): se exportan las funciones sin ejecutar ningún modo.
  return { weaponBasesFor = weaponBasesFor, realismDetail = realismDetail, bestVariant = bestVariant, applyVariant = applyVariant, needsShield = needsShield, needsDual = needsDual, family = family, applyConfig = applyConfig, nodeAttrs = nodeAttrs, refineTree = refineTree, balanceAttrs = balanceAttrs, saveTree = saveTree, loadTree = loadTree, mainDps = mainDps, oddBase = oddBase, grantFor = grantFor, CAND = CAND,
    newBase = newBase, equipStandardGear = equipStandardGear, makeItem = makeItem, topBase = topBase,
    fullRecalc = fullRecalc, dpsOf = dpsOf, poolOf = poolOf, objective = objective, freshCalc = freshCalc,
    mainGroup = mainGroup, mainActiveSkill = mainActiveSkill, allSupports = allSupports, family = family,
    gemEntry = gemEntry, setSupports = setSupports, chooseSupports = chooseSupports, greedyTree = greedyTree,
    greedyAscendancy = greedyAscendancy, finalStats = finalStats, allocatedIds = allocatedIds, names = names,
    emit = emit, rebuildRow = rebuildRow, inspectRow = inspectRow, gemByName = gemByName,
    FAST = FAST, TREE_FAST = TREE_FAST, HOOK = HOOK, LAMBDA = LAMBDA, CLASS_DEF = CLASS_DEF, LEVEL = LEVEL,
  }
end
if ARGS[1] == "--assets" then
  -- Datos para los iconos del informe visual (optimizer/icons.py).
  local gems, nodes, ascs = {}, {}, {}
  for id, g in pairs(data.gems) do
    local ge = g.grantedEffect
    gems[id] = { name = g.name, icon = ge.icon, color = ge.color, support = ge.support or false,
                 lineage = g.tags and g.tags.lineage or false }
  end
  for id, n in pairs(build.spec.tree.nodes) do
    if n.type == "Keystone" or n.type == "Notable" then
      nodes[tostring(id)] = { dn = n.dn, type = n.type, icon = n.icon, asc = n.ascendancyName, sd = n.sd }
    end
  end
  for cid, c in pairs(build.spec.tree.classes) do
    for aid, a in pairs(c.classes) do
      ascs[a.name] = { class = c.name, image = a.background and a.background.image, ascId = aid, classId = cid }
    end
  end
  io.stdout:write("@@ASSETS@@", dkjson.encode({ gems = gems, nodes = nodes, ascendancies = ascs }), "\n")
elseif ARGS[1] == "--inspect" then
  for line in io.lines(ARGS[2]) do
    if line:match("%S") then
      local r = dkjson.decode(line)
      local ok, res = pcall(inspectRow, r)
      if not ok then res = { gem = r.gem, ascendancy = r.ascendancy, error = tostring(res) } end
      io.stdout:write("@@INSPECT@@", dkjson.encode(res), "\n")
      io.stdout:flush()
    end
  end
elseif ARGS[1] == "--skills" then
  local list = {}
  for id, g in pairs(data.gems) do
    local ge = g.grantedEffect
    -- Antes solo Tier > 0; las 205 activas con Tier 0 (muchas de 1.0: Guillotine, Thunderous Impact,
    -- Blazing Vortex, Coiling Bolts…) quedaban fuera (contraste con poe.ninja, 20-12-2026).
    -- Las que da un único entran solo si sabemos qué único (se lleva puesto en su ranura).
    if not ge.support and (not ge.fromItem or grantFor(g)) then list[#list + 1] = g end
  end
  table.sort(list, function(a, b) return a.name < b.name end)
  for _, g in ipairs(list) do
    local wt = {}
    for k in pairs(g.grantedEffect.weaponTypes or {}) do wt[#wt + 1] = k end
    table.sort(wt)
    io.stdout:write("@@SKILL@@", dkjson.encode({ gemId = g.id, name = g.name, tags = g.tagString,
      gemType = g.gemType, weaponTypes = wt, tier = g.Tier or 0,
      grantedItem = grantFor(g) and grantFor(g).title or nil }), "\n")
  end
  local cls = {}
  for id, c in pairs(build.spec.tree.classes) do
    local a = {}
    for aid, x in pairs(c.classes) do if aid ~= 0 then a[#a + 1] = x.name end end
    table.sort(a)
    io.stdout:write("@@CLASS@@", dkjson.encode({ id = id, name = c.name, ascendancies = a }), "\n")
  end
elseif ARGS[1] == "--granted" then
  -- Habilidades que concede un nodo de ascensión ("Grants Skill: X") y que existen como gema en PoB.
  local byName = {}
  for id, g in pairs(data.gems) do
    if not g.grantedEffect.support and (not byName[g.name] or byName[g.name].grantedEffect.fromItem) then byName[g.name] = g end
  end
  for classId, c in pairs(build.spec.tree.classes) do
    for ascId, a in pairs(c.classes) do
      for nodeId, node in pairs(build.spec.nodes) do
        if node.ascendancyName == a.name then
          for _, line in ipairs(node.sd or {}) do
            local nm = line:match("^Grants Skill: (.+)$")
            local g = nm and byName[nm]
            if g then
              io.stdout:write("@@GRANT@@", dkjson.encode({ classId = classId, ascId = ascId, ascendancy = a.name,
                nodeId = nodeId, node = node.dn, gemId = g.id, name = g.name }), "\n")
            end
          end
        end
      end
    end
  end
elseif ARGS[1] == "--run" then
  for line in io.lines(ARGS[2]) do
    local classId, gemId, ascId, nodeId = line:match("^(%d+)\t([^\t]+)\t?(%d*)\t?(%d*)$")
    if classId then
      local ok, err = pcall(runJob, tonumber(classId), gemId, tonumber(ascId), tonumber(nodeId))
      if not ok then
        emit({ classId = tonumber(classId), gemId = gemId, error = tostring(err) })
      end
      io.stdout:write("@@DONE@@", line, "\n")
      if PROFILE then io.stderr:write("PROFILE ", dkjson.encode(prof), "\n") end
      io.stdout:flush()
    end
  end
else
  io.stderr:write("uso: screen.lua --skills | --run trabajos.txt\n")
  os.exit(2)
end
