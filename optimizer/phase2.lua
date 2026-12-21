-- Fase 2 (búsqueda profunda): para un candidato del cribado (ascensión × habilidad) y un
-- presupuesto (barato/medio/caro) monta una build con equipo realista y la mejora por
-- coordenadas: equipo raro con mods reales de cada base → únicos (con precio de poe.ninja)
-- → soportes (incluidos los de linaje) → árbol → ascensión, y vuelta a empezar.
-- Devuelve una línea "@@P2@@{json}" por trabajo.
--
-- Uso (desde vendor/PathOfBuilding-PoE2/src):
--   luajit ../../../optimizer/phase2.lua trabajos.jsonl
--   (cada línea: fila del cribado + "budget" + "prices" {único: divines})
--
-- Velocidad: todo se evalúa con el calculador rápido de PoB (sin EHP) y sustituyendo una pieza
-- con repSlotName/repItem, sin reconstruir la build; el EHP completo solo al final.

local ARGS = { unpack(arg) }
SCREEN_LIB = true
local S = dofile("../../../optimizer/screen.lua")
local dkjson = require("dkjson")

local ROUNDS = tonumber(os.getenv("P2_ROUNDS") or "2")
NO_JEWELS = os.getenv("P2_NO_JEWELS") == "1"
local ILVL = 82
-- Tier de cada mod según presupuesto (1 = el mejor que sale a nivel de objeto 82).
-- Presupuestos: barato = 0–10 div, medio = 10–50 div, caro = más de 50 div.
local TIER = { barato = 4, medio = 2, caro = 1 }
-- Valor del rango del mod: mínimo, medio o máximo.
local ROLL = { barato = 0.3, medio = 0.6, caro = 0.9 }
-- Tope de gasto en únicos (divines). Los raros no tienen precio de mercado: se supone que un
-- raro barato cuesta ~0, uno medio ~0,3 y uno caro ~3 divines por pieza (orientativo).
local CAP = { barato = 10, medio = 50, caro = 1e9 }
local RARE_PRICE = { barato = 0.2, medio = 1.5, caro = 6 }
local RARE_JEWEL_PRICE = { barato = 0.1, medio = 1, caro = 4 }

local SLOTS = { "Weapon 1", "Weapon 2", "Helmet", "Body Armour", "Gloves", "Boots", "Belt", "Amulet", "Ring 1", "Ring 2" }
-- Frascos y charms: solo únicos, activos (se asume que se mantienen activos, como en la config de poe.ninja).
local EXTRA_SLOTS = { "Flask 1", "Flask 2", "Charm 1", "Charm 2", "Charm 3" }
local SLOT_UNIQUE_TYPE = { Helmet = "helmet", ["Body Armour"] = "body", Gloves = "gloves", Boots = "boots",
  Belt = "belt", Amulet = "amulet", ["Ring 1"] = "ring", ["Ring 2"] = "ring" }

---------------------------------------------------------------------------
-- Objetivo: ln DPS + λ ln(Vida+EE) − penalización si faltan atributos
---------------------------------------------------------------------------
local reqCache = {}
local function attrPenalty(out)
  local p = 0
  for _, a in ipairs({ "Str", "Dex", "Int" }) do
    local need = reqCache[a] or 0
    if need > (out[a] or 0) then p = p + (need - (out[a] or 0)) / 20 end
  end
  return p
end
-- Soportes cuya habilidad creada depende de algo que contra un jefe no pasa o que la build no
-- controla, y que PoB 0.26 cuenta como si saliera sin parar (revisado a mano, 20-12-2026):
--   * al morir un enemigo o con cadáveres: Bone Shrapnel, Bursting Plague, Eonyr's Thunder, Fiery Death,
--     Frozen Spite, Impending Doom, Infernal Empowerment, Tawhoa's Tending, Volatile Shades, Xibaqua's Rending;
--   * con la armadura del enemigo rota del todo por otra fuente (la habilidad soportada no puede romperla):
--     Armour Implosion, Battershout, Runeforged Blades;
--   * al recibir golpes o aturdimientos: Deadly Resolve, Wind Wave.
local DEATH_SUPPORTS = { ["Bone Shrapnel"] = true, ["Bursting Plague"] = true, ["Eonyr's Thunder"] = true,
  ["Fiery Death"] = true, ["Frozen Spite"] = true, ["Impending Doom"] = true, ["Infernal Empowerment"] = true,
  ["Tawhoa's Tending"] = true, ["Volatile Shades"] = true, ["Xibaqua's Rending"] = true,
  ["Armour Implosion"] = true, ["Battershout"] = true, ["Runeforged Blades"] = true,
  ["Deadly Resolve"] = true, ["Wind Wave"] = true }
local function updateExclude()
  local ex = {}
  local g = S.mainGroup()
  for i = 2, #(g and g.gemList or {}) do
    local gd = g.gemList[i].gemData
    if gd and DEATH_SUPPORTS[gd.name] and gd.additionalGrantedEffectId1 then
      local ge = data.skills[gd.additionalGrantedEffectId1]
      if ge and ge.name then ex[ge.name] = true end
    end
  end
  S.HOOK.exclude = ex
  local act = S.mainActiveSkill()
  S.HOOK.mainName = act and act.activeEffect and act.activeEffect.grantedEffect.name or nil
end
S.HOOK.full = true
-- Resistencias elementales al 75 % (máximo) son obligatorias en el juego real: cada punto que
-- falte penaliza; la de caos suma un poco (hasta 0 %, luego nada).
local function resPenalty(out)
  local p = 0
  for _, e in ipairs({ "Fire", "Cold", "Lightning" }) do
    local r = out[e .. "Resist"] or 0
    if r < 75 then p = p + (75 - r) / 25 end
  end
  local c = out.ChaosResist or 0
  if c < 0 then p = p + (-c) / 100 end
  return p
end
-- Espíritu: reservar más del que hay no es una build válida.
local function spiritPenalty(out)
  local u = out.SpiritUnreserved
  if u and u < 0 then return 2 + (-u) / 30 end
  return 0
end
-- Pasada «tanque» (P2_TANK=1, con SCREEN_LAMBDA=2): además de más peso a la vida, premia la mitigación.
-- Supervivencia ≈ −ln(daño que entra): evasión (solo ataques, peso 0,5), bloqueo, armadura frente a un golpe
-- de referencia de 1.500 (peso 0,5) y resistencia al caos (peso 0,25).
local TANK = os.getenv("P2_TANK") == "1"
local function survival(out)
  local function m(x) return -math.log(1 - math.min(math.max(x, 0), 0.9)) end
  local ev = (out.EvadeChance or 0) / 100
  local blk = (out.EffectiveBlockChance or out.BlockChance or 0) / 100
  local a = out.Armour or 0
  local dr = a / (a + 10 * 1500)
  local chaos = (out.ChaosResist or 0) / 100
  local chaosTerm = chaos >= 0 and m(chaos) or -m(-chaos)
  return 0.5 * m(ev) + m(blk) + 0.5 * m(dr) + 0.25 * chaosTerm
end
S.HOOK.objective = function(out)
  updateExclude()
  return math.log(S.dpsOf(out) + 1) + S.LAMBDA * math.log(S.poolOf(out) + 1) - attrPenalty(out) - resPenalty(out)
         - spiritPenalty(out) + (TANK and survival(out) or 0)
end

local function refreshRequirements()
  reqCache = { Str = 0, Dex = 0, Int = 0 }
  for _, slot in ipairs(SLOTS) do
    local s = build.itemsTab.slots[slot]
    local it = s and build.itemsTab.items[s.selItemId]
    if it and it.requirements then
      reqCache.Str = math.max(reqCache.Str, it.requirements.strMod or it.requirements.str or 0)
      reqCache.Dex = math.max(reqCache.Dex, it.requirements.dexMod or it.requirements.dex or 0)
      reqCache.Int = math.max(reqCache.Int, it.requirements.intMod or it.requirements.int or 0)
    end
  end
end

---------------------------------------------------------------------------
-- Mods reales por base
---------------------------------------------------------------------------
local function modWeight(mod, tags)
  for i, key in ipairs(mod.weightKey or {}) do
    if tags[key] or key == "default" then return mod.weightVal[i] or 0 end
  end
  return 0
end

local poolCache = {}
local function modPool(base)
  -- { Prefix = { group = {mods ordenados de mejor a peor} }, Suffix = {...} }
  if poolCache[base.name] then return poolCache[base.name] end
  local tags = base.tags or {}
  local pool = { Prefix = {}, Suffix = {} }
  local modTable = data.itemMods[base.type == "Jewel" and "Jewel" or base.type == "Charm" and "Charm"
    or base.type == "Flask" and "Flask" or "Item"]
  for id, mod in pairs(modTable) do
    if (mod.type == "Prefix" or mod.type == "Suffix") and (mod.level or 1) <= ILVL and modWeight(mod, tags) > 0 then
      local g = pool[mod.type][mod.group] or {}
      g[#g + 1] = mod
      pool[mod.type][mod.group] = g
    end
  end
  for _, t in pairs(pool) do
    for _, g in pairs(t) do table.sort(g, function(a, b) return (a.level or 0) > (b.level or 0) end) end
  end
  poolCache[base.name] = pool
  return pool
end

local function rollLine(line, f)
  return (line:gsub("%((%-?[%d%.]+)%-(%-?[%d%.]+)%)", function(a, b)
    a, b = tonumber(a), tonumber(b)
    local v = a + (b - a) * f
    if math.floor(a) == a and math.floor(b) == b then v = math.floor(v + 0.5) end
    return tostring(v)
  end))
end

local function modLines(mod, budget)
  local out = {}
  for _, line in ipairs(mod) do out[#out + 1] = rollLine(line, ROLL[budget]) end
  return out
end

local function pickTier(group, budget)
  return group[math.min(TIER[budget], #group)]
end

local function rareItem(base, mods, budget, slot)
  local lines = { "Rarity: RARE", "Fase2", base.name }
  if slot == "Weapon 1" then lines[#lines + 1] = "Quality: 20" end
  for _, m in ipairs(mods) do
    for _, l in ipairs(modLines(m, budget)) do lines[#lines + 1] = l end
  end
  return S.makeItem(table.concat(lines, "\n"))
end

---------------------------------------------------------------------------
-- Evaluación con una pieza sustituida (sin reconstruir la build)
---------------------------------------------------------------------------
local calc, calcBase
local function resetCalc()
  S.fullRecalc()
  refreshRequirements()
  calc, calcBase = S.freshCalc()
end
-- Al cambiar una pieza no se puede reutilizar la parte de objetos (requirementsItems).
local ITEM_FAST = { nodeAlloc = true, requirementsGems = true, skipEHP = true }
local function evalItem(slot, item)
  return S.objective(calc({ repSlotName = slot, repItem = item }, true, ITEM_FAST))
end
local function setActive(slot)
  local s = build.itemsTab.slots[slot]
  if s and (slot:match("^Flask") or slot:match("^Charm")) then
    s.active = true
    if build.itemsTab.activeItemSet[slot] then build.itemsTab.activeItemSet[slot].active = true end
  end
end
local function equip(slot, item)
  local id = build.itemsTab:AddItem(item, true)
  build.itemsTab.slots[slot]:SetSelItemId(item.id)
  setActive(slot)
  build.itemsTab:PopulateSlots()
end

local function currentBase(slot)
  local s = build.itemsTab.slots[slot]
  local it = s and build.itemsTab.items[s.selItemId]
  return it and it.baseName, it
end

local baseByName = {}
local function findBase(name)
  if baseByName[name] == nil then
    baseByName[name] = S.topBase(function(b) return b.name == name end) or false
  end
  return baseByName[name] or nil
end

local TOPK = tonumber(os.getenv("P2_TOPK") or "10")
local function optimiseRare(slot, budget, baseName)
  -- Greedy: 3 prefijos + 3 sufijos. Para no evaluar todos los grupos en cada paso, primero se
  -- mide cada grupo solo y en cada paso se prueban exactos solo los TOPK mejores que queden.
  local base = findBase(baseName)
  if not base then return nil end
  local pool = modPool(base)
  local chosen, used = {}, {}
  local cur = evalItem(slot, rareItem(base, chosen, budget, slot))
  local single = {}
  for _, t in ipairs({ "Prefix", "Suffix" }) do
    for grp, g in pairs(pool[t]) do
      local m = pickTier(g, budget)
      single[#single + 1] = { m = m, v = evalItem(slot, rareItem(base, { m }, budget, slot)) - cur }
    end
  end
  table.sort(single, function(a, b) return a.v > b.v or (a.v == b.v and a.m.group < b.m.group) end)
  local nPre, nSuf = 0, 0
  for _ = 1, 6 do
    local bestM, bestV, tried = nil, nil, 0
    for _, c in ipairs(single) do
      local m = c.m
      if not used[m.group] and ((m.type == "Prefix" and nPre < 3) or (m.type == "Suffix" and nSuf < 3)) then
        local trial = { unpack(chosen) }
        trial[#trial + 1] = m
        local v = evalItem(slot, rareItem(base, trial, budget, slot))
        if not bestV or v > bestV then bestM, bestV = m, v end
        tried = tried + 1
        if tried >= TOPK then break end
      end
    end
    if not bestM or bestV <= cur then break end
    chosen[#chosen + 1] = bestM
    used[bestM.group] = true
    if bestM.type == "Prefix" then nPre = nPre + 1 else nSuf = nSuf + 1 end
    cur = bestV
  end
  return rareItem(base, chosen, budget, slot), cur, chosen
end

---------------------------------------------------------------------------
-- Únicos
---------------------------------------------------------------------------
-- PoB ya trae los únicos parseados en main.uniqueDB (443 en 0.26).
local SLOT_TYPE = { Helmet = "Helmet", ["Body Armour"] = "Body Armour", Gloves = "Gloves", Boots = "Boots",
  Belt = "Belt", Amulet = "Amulet", ["Ring 1"] = "Ring", ["Ring 2"] = "Ring",
  ["Flask 1"] = "Flask", ["Flask 2"] = "Flask", ["Charm 1"] = "Charm", ["Charm 2"] = "Charm", ["Charm 3"] = "Charm" }
local uniqueCache = {}
local function uniqueOK(it)
  return it and it.title and it.base and (not it.requirements or (it.requirements.level or 0) <= S.LEVEL)
end
local function uniquesFor(slot, baseName)
  local isW = slot == "Weapon 1" or slot == "Weapon 2"
  if isW and not baseName then return {} end
  local key = isW and (slot .. "|" .. tostring(baseName)) or slot
  if uniqueCache[key] then return uniqueCache[key] end
  local list, wb = {}, isW and findBase(baseName)
  for _, it in pairs(main.uniqueDB.list) do
    if uniqueOK(it) then
      if wb then
        if it.base.type == wb.type and it.base.subType == wb.subType then list[#list + 1] = it end
      elseif it.base.type == SLOT_TYPE[slot] then
        list[#list + 1] = it
      end
    end
  end
  table.sort(list, function(a, b) return a.title < b.title end)
  uniqueCache[key] = list
  return list
end


---------------------------------------------------------------------------
-- Joyas: una joya rara de prueba (mods elegidos para esta build) en todos los huecos del árbol,
-- para que el árbol greedy valore los huecos; después, joyas únicas hueco a hueco.
---------------------------------------------------------------------------
local JEWEL_BASES
local function jewelBases()
  if not JEWEL_BASES then
    JEWEL_BASES = {}
    for _, b in pairs(data.itemBases) do
      if b.type == "Jewel" and not b.subType and not (b.tags or {}).not_for_sale then JEWEL_BASES[#JEWEL_BASES + 1] = b.name end
    end
    table.sort(JEWEL_BASES)
  end
  return JEWEL_BASES
end
local function socketNodes()
  local l = {}
  for id in pairs(build.itemsTab.sockets) do
    local n = build.spec.nodes[id]
    if n and not n.containJewelSocket and build.itemsTab.slots["Jewel " .. id] then l[#l + 1] = n end
  end
  table.sort(l, function(a, b) return a.id < b.id end)
  return l
end
local function bestRareJewel(budget)
  local sock, tmp
  for _, n in ipairs(socketNodes()) do if n.alloc then sock = n break end end
  if not sock then
    for _, n in ipairs(socketNodes()) do
      if n.path and #n.path > 0 and (not sock or #n.path < #sock.path) then sock = n end
    end
    if not sock then return nil end
    build.spec:AllocNode(sock); tmp = sock
  end
  resetCalc()
  local bestBase, bestMods, bestV
  for _, bn in ipairs(jewelBases()) do
    local it, v, mods = optimiseRare("Jewel " .. sock.id, budget, bn)
    if it and (not bestV or v > bestV) then bestBase, bestMods, bestV = bn, mods, v end
  end
  if tmp then build.spec:DeallocNode(tmp) end
  if not bestBase then return nil end
  return { base = findBase(bestBase), mods = bestMods }
end
local function fillSockets(proto, budget)
  for _, n in ipairs(socketNodes()) do
    local held = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
    if not (held and held.rarity == "UNIQUE") then
      equip("Jewel " .. n.id, rareItem(proto.base, proto.mods, budget, "Jewel"))
    end
  end
end
local uniqueJewels
local function uniqueJewelList()
  if not uniqueJewels then
    uniqueJewels = {}
    for _, it in pairs(main.uniqueDB.list) do
      if uniqueOK(it) and it.base.type == "Jewel" then uniqueJewels[#uniqueJewels + 1] = it end
    end
    table.sort(uniqueJewels, function(a, b) return a.title < b.title end)
  end
  return uniqueJewels
end
-- Únicas hueco a hueco (sin repetir), dentro del presupuesto. Devuelve lo gastado.
local function chooseUniqueJewels(budget, prices, spent, log)
  local used, got = {}, {}
  for _, n in ipairs(socketNodes()) do
    local held = build.itemsTab.items[(build.itemsTab.slots["Jewel " .. n.id] or {}).selItemId or 0]
    if held and held.rarity == "UNIQUE" then used[held.title] = true end
    if n.alloc and not (held and held.rarity == "UNIQUE") then
      local slot = "Jewel " .. n.id
      resetCalc()
      local cur = S.objective(calcBase)
      local bestIt, bestV, bestP
      for _, it in ipairs(uniqueJewelList()) do
        local p = prices[it.title]
        local cost = p or (budget == "caro" and 0 or nil)
        if cost and not used[it.title] and spent + cost <= CAP[budget] then
          local v = evalItem(slot, it)
          if v > cur + 1e-6 and (not bestV or v > bestV) then bestIt, bestV, bestP = it, v, cost end
        end
      end
      if bestIt then
        spent = spent + bestP
        used[bestIt.title] = true
        got[#got + 1] = bestIt.title
        equip(slot, S.makeItem(bestIt.raw))
        log[#log + 1] = string.format("joya única: %s (+%.3f)", bestIt.title, bestV - cur)
      end
    end
  end
  return spent, got
end
local function jewelSummary()
  local nRare, uniq = 0, {}
  for _, n in ipairs(socketNodes()) do
    if n.alloc then
      local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId]
      if it and it.rarity == "UNIQUE" then uniq[#uniq + 1] = it.title elseif it then nRare = nRare + 1 end
    end
  end
  return nRare, uniq
end
---------------------------------------------------------------------------
-- Habilidades de Espíritu (persistentes: heraldos, auras, Berserk, Wind Dancer…) y Blasphemy con
-- una maldición: grupos aparte elegidos greedy (hasta 3) mientras quepan en el Espíritu.
---------------------------------------------------------------------------
local PERSIST, CURSES
local function persistentLists()
  if PERSIST then return PERSIST, CURSES end
  PERSIST, CURSES = {}, {}
  local seen = {}
  for _, g in pairs(data.gems) do
    local ge = g.grantedEffect
    -- Solo gemas normales (Tier > 0): las de Tier 0 suelen venir de un nodo de ascensión o de un
    -- objeto (Into the Breach, Virtuous Barrier…) y no se pueden poner sin él.
    if not ge.support and not ge.fromItem and g.tags and not seen[g.name] and (g.Tier or 0) > 0 then
      seen[g.name] = true
      if g.tags.persistent and g.name ~= "Blasphemy" then PERSIST[#PERSIST + 1] = g end
      if g.tags.curse then CURSES[#CURSES + 1] = g end
    end
  end
  table.sort(PERSIST, function(a, b) return a.name < b.name end)
  table.sort(CURSES, function(a, b) return a.name < b.name end)
  return PERSIST, CURSES
end

local function addGroup(gems)
  local list = {}
  for i, g in ipairs(gems) do
    local e = S.gemEntry(g)
    e.level, e.quality = g.naturalMaxLevel or 20, 20
    list[i] = e
  end
  local group = { label = "fase2", enabled = true, gemList = list }
  table.insert(build.skillsTab.socketGroupList, group)
  build.skillsTab:ProcessSocketGroup(group)
  return group
end

local function removeGroup(group)
  local l = build.skillsTab.socketGroupList
  for i = #l, 1, -1 do if l[i] == group then table.remove(l, i) end end
end

local EVAL_FAST = { skipEHP = true }
local function evalNow()
  local calc = build.calcsTab:GetMiscCalculator()
  return S.objective(calc(nil, true, EVAL_FAST))
end

local spiritGroups = {}
local function chooseSpirit(maxGroups)
  for _, g in ipairs(spiritGroups) do removeGroup(g) end
  spiritGroups = {}
  local persist, curses = persistentLists()
  local blas = S.gemByName("Blasphemy")
  local have = {}
  local picked = {}
  for _ = 1, maxGroups do
    local base = evalNow()
    local best, bestV
    local cands = {}
    for _, g in ipairs(persist) do if not have[g.name] then cands[#cands + 1] = { g } end end
    if blas and not have["Blasphemy"] then
      for _, c in ipairs(curses) do cands[#cands + 1] = { blas, c } end
    end
    for _, cand in ipairs(cands) do
      local grp = addGroup(cand)
      local ok, v = pcall(evalNow)
      removeGroup(grp)
      if ok and v > base + 0.005 and (not bestV or v > bestV) then best, bestV = cand, v end
    end
    if not best then break end
    spiritGroups[#spiritGroups + 1] = addGroup(best)
    for _, g in ipairs(best) do have[g.name] = true end
    have[best[1].name] = true
    picked[#picked + 1] = table.concat(S.names(best), " + ")
  end
  return picked
end

---------------------------------------------------------------------------
-- Mano secundaria: carcaj con arco; escudo, foco o una segunda arma del mismo tipo con armas de
-- una mano; con armas a dos manos, una segunda igual solo con Giant's Blood (se fuerza el nodo).
---------------------------------------------------------------------------
local forcedNodes = {}
local function nodeByName(name)
  for id, n in pairs(build.spec.nodes) do if n.dn == name and not n.ascendancyName then return n end end
end

local function offhandCandidates(mainBaseName)
  local mb = findBase(mainBaseName)
  if not mb then return {} end
  local out = {}
  local function add(pred, needGB)
    local b = S.topBase(pred)
    if b then out[#out + 1] = { base = b.name, gb = needGB } end
  end
  if mb.type == "Bow" then
    add(function(b) return b.type == "Quiver" end)
  elseif mb.tags and mb.tags.twohand then
    add(function(b) return b.type == mb.type and b.subType == mb.subType end, true)
    add(function(b) return b.type == "Shield" end, true)
  else
    add(function(b) return b.type == "Shield" end)
    add(function(b) return b.type == "Focus" end)
    add(function(b) return b.type == mb.type and b.subType == mb.subType end)
  end
  return out
end

---------------------------------------------------------------------------
-- Un trabajo
---------------------------------------------------------------------------
local function snapshotItems()
  local t = {}
  local all = {}
  for _, sl in ipairs(SLOTS) do all[#all + 1] = sl end
  for _, sl in ipairs(EXTRA_SLOTS) do all[#all + 1] = sl end
  for _, slot in ipairs(all) do
    local s = build.itemsTab.slots[slot]
    local it = s and build.itemsTab.items[s.selItemId]
    if it then t[slot] = { name = it.title or it.name, base = it.baseName, rarity = it.rarity, raw = it.raw } end
  end
  for id in pairs(build.itemsTab.sockets) do
    local s = build.itemsTab.slots["Jewel " .. id]
    local it = s and build.spec.allocNodes[id] and build.itemsTab.items[s.selItemId]
    if it then t["Jewel " .. id] = { name = it.title or it.name, base = it.baseName, rarity = it.rarity, raw = it.raw } end
  end
  return t
end

-- Soportes de linaje con precio de poe.ninja: entran en cualquier presupuesto si cuestan menos
-- que el tope por gema (sin precio conocido, solo en «caro»). Se filtra la lista de soportes
-- de screen.lua en su sitio (la cachea), partiendo siempre de la lista completa.
local GEM_CAP = { barato = 3, medio = 20, caro = 1e9 }
local fullSupportList
local function filterLineage(budget, lp)
  local list = S.allSupports()
  if not fullSupportList then fullSupportList = { unpack(list) } end
  for i = #list, 1, -1 do list[i] = nil end
  for _, g in ipairs(fullSupportList) do
    local ok = true
    if g.tags and g.tags.lineage then
      local p = lp and lp[g.name]
      ok = (p and p <= GEM_CAP[budget]) or (not p and budget == "caro")
    end
    if ok then list[#list + 1] = g end
  end
end

local function runJob(job)
  local t0 = os.clock()
  filterLineage(job.budget or "medio", job.lineagePrices)
  if job.weaponType then
    local b = S.topBase(function(b) return b.type == job.weaponType and not b.subType end)
    job.weapon = b and b.name or "ninguna"
  end
  S.rebuildRow(job)
  S.mainGroup().includeInFullDPS = true
  local budget = job.budget or "medio"
  local prices = job.prices or {}
  local spent, uniques = 0, {}
  local baseNames = {}
  for _, slot in ipairs(SLOTS) do baseNames[slot] = (currentBase(slot)) end
  local log = {}
  forcedNodes, spiritGroups = {}, {}
  local spiritPicked = {}
  -- Combo forzado (fase 4): únicos fijos en su ranura (no se cambian) y nodos siempre asignados.
  local locked, forcedJewels = {}, {}
  local forced = job.forced or {}
  -- Si la habilidad la da un único, ese único va fijo en su ranura (forzado).
  local gr = S.grantFor(data.gems[job.gemId])
  if gr then
    forced = { items = { { slot = gr.slot, name = gr.title } }, nodes = forced.nodes }
    for _, f in ipairs((job.forced or {}).items or {}) do
      if f.slot ~= gr.slot then table.insert(forced.items, f) end
    end
  end
  for _, f in ipairs(forced.items or {}) do
    local it
    for _, u in pairs(main.uniqueDB.list) do if u.title == f.name then it = u break end end
    if not it then error("único forzado no encontrado: " .. f.name) end
    if f.slot == "Jewel" then
      forcedJewels[#forcedJewels + 1] = it
    else
      local slot = f.slot
      if slot == "Ring 1" and locked["Ring 1"] then slot = "Ring 2" end
      equip(slot, S.makeItem(it.raw))
      uniques[slot], locked[slot] = it.title, true
      baseNames[slot] = it.baseName
      spent = spent + (prices[it.title] or 0)
    end
    log[#log + 1] = "forzado: " .. f.name
  end
  for _, name in ipairs(forced.nodes or {}) do
    local n
    for _, x in pairs(build.spec.nodes) do
      if x.dn == name and (not x.ascendancyName or x.ascendancyName == build.spec.curAscendClassName) then n = x break end
    end
    if not n then error("nodo forzado no encontrado: " .. name) end
    if not n.alloc then build.spec:AllocNode(n) end
    forcedNodes[n.id] = true
    log[#log + 1] = "forzado: " .. name
  end
  if #forcedJewels > 0 then
    -- hueco más cercano para cada joya forzada
    for _, it in ipairs(forcedJewels) do
      local best
      for _, n in ipairs(socketNodes()) do
        local sl = build.itemsTab.slots["Jewel " .. n.id]
        local cur = sl and build.itemsTab.items[sl.selItemId]
        if not (cur and cur.rarity == "UNIQUE") and (n.alloc or (n.path and #n.path > 0)) then
          local d = n.alloc and 0 or #n.path
          if not best or d < best.d then best = { n = n, d = d } end
        end
      end
      if best then
        if not best.n.alloc then build.spec:AllocNode(best.n) end
        forcedNodes[best.n.id] = true
        equip("Jewel " .. best.n.id, S.makeItem(it.raw))
        spent = spent + (prices[it.title] or 0)
        uniques["Joya: " .. it.title] = it.title
      end
    end
  end
  S.fullRecalc()
  for round = 1, ROUNDS do
    -- 1) Raros con mods reales
    for _, slot in ipairs(SLOTS) do
      if not uniques[slot] and baseNames[slot] then
        resetCalc()
        local it = optimiseRare(slot, budget, baseNames[slot])
        if it then equip(slot, it) end
      end
    end
    -- 1b) Mano secundaria (solo en la primera vuelta; en la segunda se re-optimizan sus mods)
    if round == 1 and baseNames["Weapon 1"] and not locked["Weapon 2"] then
      resetCalc()
      local bestV, bestC, bestIt = S.objective(calcBase)
      for _, c in ipairs(offhandCandidates(baseNames["Weapon 1"])) do
        local gbNode = c.gb and nodeByName("Giant's Blood")
        if not c.gb or gbNode then
          if gbNode and not gbNode.alloc then build.spec:AllocNode(gbNode) end
          resetCalc()
          local it, v = optimiseRare("Weapon 2", budget, c.base)
          if it and v and v > bestV + 0.01 then bestV, bestC, bestIt = v, c, it end
          if gbNode and gbNode.alloc and not forcedNodes[gbNode.id] then build.spec:DeallocNode(gbNode) end
        end
      end
      if bestC then
        if bestC.gb then
          local gbNode = nodeByName("Giant's Blood")
          if not gbNode.alloc then build.spec:AllocNode(gbNode) end
          forcedNodes[gbNode.id] = true
        end
        baseNames["Weapon 2"] = bestC.base
        equip("Weapon 2", bestIt)
        log[#log + 1] = "mano secundaria: " .. bestC.base .. (bestC.gb and " (con Giant's Blood)" or "")
      end
      resetCalc()
    end
    -- 2) Únicos: cada uno se compara con la pieza actual, dentro del presupuesto (también frascos y charms)
    local uSlots = {}
    for _, sl in ipairs(SLOTS) do uSlots[#uSlots + 1] = sl end
    for _, sl in ipairs(EXTRA_SLOTS) do if build.itemsTab.slots[sl] then setActive(sl); uSlots[#uSlots + 1] = sl end end
    for _, slot in ipairs(uSlots) do
      if not locked[slot] then
      resetCalc()
      local cur = S.objective(calcBase)
      local list = uniquesFor(slot, baseNames[slot])
      if round == 1 then log[#log + 1] = string.format("%s: %d únicos posibles", slot, #list) end
      local bestIt, bestV, bestP
      local freed = uniques[slot] and (prices[uniques[slot]] or 0) or 0
      -- el tope cuenta también lo que costarán los raros que queden y ~2 joyas raras
      local nRare = 0
      for _, sl in ipairs(SLOTS) do
        if sl ~= slot and not uniques[sl] and baseNames[sl] then nRare = nRare + 1 end
      end
      local reserve = nRare * RARE_PRICE[budget] + 2 * RARE_JEWEL_PRICE[budget]
      for _, it in ipairs(list) do
        local p = prices[it.title]
        local cost = p or (budget == "caro" and 0 or nil)  -- sin precio: solo en el presupuesto caro
        local other = (slot == "Ring 1" and uniques["Ring 2"] == it.title) or (slot == "Ring 2" and uniques["Ring 1"] == it.title)
        for _, sl in ipairs(EXTRA_SLOTS) do if sl ~= slot and uniques[sl] == it.title then other = true end end
        if cost and not other and spent - freed + cost + reserve <= CAP[budget] then
          local v = evalItem(slot, it)
          if v > cur + 1e-6 and (not bestV or v > bestV) then bestIt, bestV, bestP = it, v, cost end
        end
      end
      if bestIt then
        spent = spent - freed + bestP
        uniques[slot] = bestIt.title
        equip(slot, S.makeItem(bestIt.raw))
        log[#log + 1] = string.format("r%d %s: %s (+%.3f)", round, slot, bestIt.title, bestV - cur)
      end
      end
    end
    -- 3) Soportes (con linaje), 4) árbol desde cero con el equipo nuevo, 5) ascensión
    S.fullRecalc()
    local sup = S.chooseSupports()
    spiritPicked = chooseSpirit(3)
    S.fullRecalc()
    -- El árbol del cribado ya es greedy para esta habilidad: se rehace desde cero solo en la
    -- última vuelta (con el equipo definitivo) o si el trabajo no trae árbol (maldiciones).
    if round == ROUNDS or #(job.tree or {}) == 0 and round == 1 then
    local proto = round == ROUNDS and NO_JEWELS ~= true and bestRareJewel(budget)
    for id, node in pairs(build.spec.allocNodes) do
      if node ~= build.spec.nodes[build.spec.curClass.startNodeId] and not node.isAscendancyStart
         and not (job.grantedBy and node.ascendancyName) then
        node.alloc = false; build.spec.allocNodes[id] = nil
      end
    end
    build.spec:BuildAllDependsAndPaths()
    for id in pairs(forcedNodes) do
      local n = build.spec.nodes[id]
      if n and not n.alloc then build.spec:AllocNode(n) end
    end
    if proto then fillSockets(proto, budget); S.CAND.sockets = true end
    S.greedyTree()
    S.CAND.sockets = false
    if proto then
      local got
      spent, got = chooseUniqueJewels(budget, prices, spent, log)
      for _, t in ipairs(got) do uniques["Joya: " .. t] = t end
    end
    S.greedyAscendancy()
    S.chooseSupports()
    end
  end
  -- Final: cálculo completo con EHP
  S.HOOK.full = true
  local st = S.finalStats()
  local out = build.calcsTab.mainOutput
  local r = {
    key = job.key, ascendancy = job.ascendancy, class = job.class, gem = job.gem, gemId = job.gemId, budget = budget,
    DPS = (function() updateExclude(); return S.dpsOf(out) end)(), FullDPS = out.FullDPS,
    excluded = (function() local l = {} for k in pairs(S.HOOK.exclude or {}) do l[#l + 1] = k end return l end)(), CombinedDPS = out.CombinedDPS, TotalEHP = out.TotalEHP,
    Life = out.Life, EnergyShield = out.EnergyShield, Armour = out.Armour, Evasion = out.Evasion,
    Speed = out.Speed, AreaOfEffectRadius = out.AreaOfEffectRadius, ProjectileCount = out.ProjectileCount,
    PierceCount = out.PierceCount, ChainMax = out.ChainMax, CritChance = out.CritChance,
    Str = out.Str, Dex = out.Dex, Int = out.Int, req = reqCache, reqOK = attrPenalty(out) == 0,
    FireResist = out.FireResist, ColdResist = out.ColdResist, LightningResist = out.LightningResist,
    ChaosResist = out.ChaosResist, resOK = resPenalty(out) == 0,
    PhysMaxHit = st.PhysMaxHit, FireMaxHit = st.FireMaxHit, ColdMaxHit = st.ColdMaxHit,
    LightningMaxHit = st.LightningMaxHit, ChaosMaxHit = st.ChaosMaxHit, EvadeChance = st.EvadeChance,
    BlockChance = st.BlockChance,
    uniquesPrice = spent, rarePrice = 0, uniques = uniques, supports = S.names((function()
      local l = {}
      for i = 2, #S.mainGroup().gemList do l[#l + 1] = S.mainGroup().gemList[i].gemData end
      return l
    end)()), tree = S.allocatedIds(false), ascNodes = S.allocatedIds(true), items = snapshotItems(),
    seconds = os.clock() - t0, log = log, spirit = spiritPicked, offhand = baseNames["Weapon 2"],
    SpiritUnreserved = out.SpiritUnreserved, Spirit = out.Spirit,
  }
  -- Fallo de PoB 0.26 con Grasping Wounds (Blood Mage): EHP con el tope de iteraciones. Igual que
  -- en el cribado, se recalcula sin ese nodo (ver optimizer/screen.lua, inspectRow).
  if (r.TotalEHP or 0) > 20 * ((r.Life or 0) + (r.EnergyShield or 0)) then
    local off = {}
    for id, n in pairs(build.spec.allocNodes) do
      for _, line in ipairs(n.sd or {}) do
        if line:match("of Life Loss from Hits is prevented") then off[#off + 1] = n end
      end
    end
    if #off > 0 then
      for _, n in ipairs(off) do n.alloc = false; build.spec.allocNodes[n.id] = nil end
      S.fullRecalc()
      r.TotalEHPPoB, r.TotalEHP = r.TotalEHP, build.calcsTab.mainOutput.TotalEHP
      r.ehpNote = "EHP sin " .. off[1].dn .. " (fallo de PoB)"
      for _, n in ipairs(off) do n.alloc = true; build.spec.allocNodes[n.id] = n end
      S.fullRecalc()
    end
  end
  local nr = 0
  for _, slot in ipairs(SLOTS) do if not uniques[slot] and baseNames[slot] then nr = nr + 1 end end
  local nJ, uJ = jewelSummary()
  r.rareJewels, r.uniqueJewels = nJ, uJ
  r.rarePrice = nr * RARE_PRICE[budget] + nJ * RARE_JEWEL_PRICE[budget]
  r.lineagePrice = 0
  for _, nm in ipairs(r.supports or {}) do
    local g = S.gemByName(nm)
    if g and g.tags and g.tags.lineage then r.lineagePrice = r.lineagePrice + ((job.lineagePrices or {})[nm] or 0) end
  end
  r.price = r.uniquesPrice + r.rarePrice + r.lineagePrice
  r.overBudget = r.price > CAP[budget] * 1.1 or nil   -- margen del 10 % (precios orientativos)
  r.forced = job.forced
  -- Habilidades del grupo (p. ej. las que crea un soporte) con su DPS
  local skills = {}
  for i, ds in ipairs(S.mainGroup().displaySkillList or {}) do
    skills[#skills + 1] = ds.activeEffect.grantedEffect.name
  end
  r.groupSkills = skills
  return r
end

if PHASE2_LIB then
  -- Modo librería (optimizer/phase3.lua)
  return { S = S, SLOTS = SLOTS, ITEM_FAST = ITEM_FAST, equip = equip, uniquesFor = uniquesFor, findBase = findBase,
           resPenalty = resPenalty, attrPenalty = attrPenalty, refreshRequirements = refreshRequirements,
           snapshotItems = snapshotItems, EXTRA_SLOTS = EXTRA_SLOTS, updateExclude = updateExclude, socketNodes = socketNodes,
           uniqueJewelList = uniqueJewelList, uniqueOK = uniqueOK, CAP = CAP, restoreSpirit = function(list)
             for _, entry in ipairs(list or {}) do
               local gems = {}
               for nm in tostring(entry):gmatch("[^+]+") do
                 local g = S.gemByName((nm:gsub("^%s+", ""):gsub("%s+$", "")))
                 if g then gems[#gems + 1] = g end
               end
               if #gems > 0 then addGroup(gems) end
             end
           end }
end
for line in io.lines(ARGS[1]) do
  if line:match("%S") then
    local job = dkjson.decode(line)
    local ok, res = pcall(runJob, job)
    if not ok then res = { key = job.key, gem = job.gem, ascendancy = job.ascendancy, budget = job.budget, error = tostring(res) } end
    io.stdout:write("@@P2@@", dkjson.encode(res), "\n")
    io.stdout:flush()
  end
end
