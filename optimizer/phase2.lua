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
-- «caro» no tiene techo (de 50 div a infinito): lo mejor que sale, como las builds de arriba de poe.ninja.
local TIER = { barato = 4, medio = 3, caro = 1 }
-- Valor del rango del mod: mínimo, medio o máximo.
local ROLL = { barato = 0.5, medio = 0.5, caro = 0.8 }
-- Mods útiles por raro (un raro con los 6 mods perfectos vale cientos de divines): el resto se dan por perdidos.
local NMODS = { barato = 4, medio = 5, caro = 6 }
local NMODS_JEWEL = { barato = 3, medio = 3, caro = 4 }
-- Tope de gasto en únicos (divines). Los raros no tienen precio de mercado: se supone que un
-- raro barato cuesta ~0, uno medio ~0,3 y uno caro ~3 divines por pieza (orientativo).
local CAP = { barato = 10, medio = 50, caro = 1e9 }
local RARE_PRICE = { barato = 0.3, medio = 2, caro = 50 }
local RARE_JEWEL_PRICE = { barato = 0.2, medio = 1, caro = 15 }

local SLOTS = { "Weapon 1", "Weapon 2", "Helmet", "Body Armour", "Gloves", "Boots", "Belt", "Amulet", "Ring 1", "Ring 2" }
-- Frascos y charms: solo únicos, activos (se asume que se mantienen activos, como en la config de poe.ninja).
-- Los charms no: solo saltan al recibir algo (congelación, aturdimiento…) y PoB los daría por siempre activos.
local EXTRA_SLOTS = { "Flask 1", "Flask 2" }
local SLOT_UNIQUE_TYPE = { Helmet = "helmet", ["Body Armour"] = "body", Gloves = "gloves", Boots = "boots",
  Belt = "belt", Amulet = "amulet", ["Ring 1"] = "ring", ["Ring 2"] = "ring" }

---------------------------------------------------------------------------
-- Objetivo: ln DPS + λ ln(Vida+EE) − penalización si faltan atributos
---------------------------------------------------------------------------
-- Requisitos de PoB (objetos, gemas y soportes, con Giant's Blood y demás modificadores).
local function attrPenalty(out)
  local p = 0
  for _, a in ipairs({ "Str", "Dex", "Int" }) do
    local need = out["Req" .. a] or 0
    if need > (out[a] or 0) then p = p + (need - (out[a] or 0)) end
  end
  return math.max(0, p - (S.HOOK.attrSlack or 0)) / 20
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
  ["Deadly Resolve"] = true, ["Wind Wave"] = true,
  -- Revisión del 25-12: piden algo que la build no pone por sí sola (armadura rota del todo, dolencias que el propio
  -- soporte impide causar, Runic Ward, generar cargas, maná lleno, objetivos clavados, enemigos cercanos…).
  ["Armour Explosion"] = true, ["Catalysing Elements"] = true, ["Charged Sparks"] = true, ["Polar Sparks"] = true,
  ["Lunar Bombardment"] = true, ["Greatwolf's Bane"] = true, ["Coursing Current"] = true, ["Darktongue's Reproach"] = true,
  ["Explosive Retreat"] = true, ["Fist Of Kalguur"] = true, ["Mana Burst"] = true, ["Morrigan's Insight"] = true,
  ["Quill Burst"] = true, ["Trickster's Shard"] = true, ["Electromagnetism"] = true, ["Dismember I"] = true,
  ["Dismember II"] = true, ["Flame Pillar"] = true, ["Haemocrystals"] = true, ["Solerai's Spite"] = true,
  ["Grounding Rod"] = true }
local function updateExclude()
  local ex = {}
  local g = S.mainGroup()
  for i = 2, #(g and g.gemList or {}) do
    local gd = g.gemList[i].gemData
    if gd and DEATH_SUPPORTS[gd.name] then
      for k = 1, 4 do
        local ge = data.skills[gd["additionalGrantedEffectId" .. k] or ""]
        if ge and ge.name then ex[ge.name] = true end
      end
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
local SPIRIT_SLACK = 0   -- en la 1.ª vuelta se deja pasarse para que los raros de la 2.ª busquen mods de Espíritu
local function spiritPenalty(out)
  local u = (out.SpiritUnreserved or 0) + SPIRIT_SLACK
  if u and u < 0 then return 2 + (-u) / 30 end
  return 0
end
-- Una habilidad cuyo coste no se puede pagar ni una vez no es una build válida.
local CURJOB  -- trabajo en curso
local BURST = { ["Eviscerate"] = true, ["Flicker Strike"] = true, ["Infernal Step"] = true }
-- Segundos que se puede atacar sin parar antes de quedarse sin maná (regeneración, robo y un frasco de maná aparte).
local FLASK_MANA = 60
local FLASK_LIFE = 100
local function drainSecs(out, res, flask)
  -- El coste es por uso: en estas PoB multiplica la velocidad por los golpes de cada uso.
  local burst = BURST[CURJOB and CURJOB.gem or ""] and out.AverageBurstHits or 1
  local rate = (out[res .. "PerSecondCost"] or 0) > 0 and out[res .. "PerSecondCost"] or (out[res .. "Cost"] or 0) * (out.Speed or 0)
  rate = rate / math.max(1, burst)
  if rate <= 0 then return 999 end
  local net = rate - (out[res .. "RegenRecovery"] or 0) - (out[res .. "LeechGainRate"] or 0) - flask
  if net <= 0 then return 999 end
  return math.min(999, (out[res .. "Unreserved"] or out[res] or 0) / net)
end
-- Con el coste en vida (Lifetap, Blood Magic) lo que se agota es la vida.
local function manaSecs(out)
  return math.min(drainSecs(out, "Mana", FLASK_MANA), drainSecs(out, "Life", FLASK_LIFE))
end
local function costPenalty(out)
  local p = 0
  local mc, mu = out.ManaCost or 0, out.ManaUnreserved or out.Mana or 0
  if mc > mu then p = p + 1 + math.log(mc / math.max(mu, 1)) end
  local lc, lu = out.LifeCost or 0, out.LifeUnreserved or out.Life or 0
  if lc >= lu and lc > 0 then p = p + 1 + math.log(lc / math.max(lu, 1)) end
  return p
end
-- Quedarse sin maná en pocos segundos resta (suave: hasta ~1) para que busque coste, robo o regeneración.
local function sustainPenalty(out)
  if os.getenv("NOSUS") then return 0 end
  return 0.4 * math.max(0, math.log(8 / math.max(manaSecs(out), 0.02)))
end
-- Modos (P2_MODE): single = un objetivo, area = rapidez limpiando un grupo de mapa, defense = daño con defensa.
-- En todos, aguantar menos de P2_MINHIT del peor tipo de daño penaliza mucho (no es una build jugable).
local MODE = os.getenv("P2_MODE") or "single"
local MINHIT = tonumber(os.getenv("P2_MINHIT") or "6000")
local HIT_KEYS = { "PhysicalMaximumHitTaken", "FireMaximumHitTaken", "ColdMaximumHitTaken",
  "LightningMaximumHitTaken", "ChaosMaximumHitTaken" }
local function worstHit(out)
  local w
  for _, k in ipairs(HIT_KEYS) do
    local h = out[k]
    if h and h == h and (not w or h < w) then w = h end
  end
  return math.min(math.max(w or S.poolOf(out), 1), 1e7)
end
-- Enemigos que alcanza cada uso en un grupo (aproximado): 0,25 enemigos/m² en el radio, o proyectiles con
-- perforación/cadenas; tope 10. En los Strike el radio es de búsqueda, no de daño: cuentan como 1.
local SEEK = { ["Orb of Storms"] = 3, ["Voltaic Barrier"] = 3, ["Rain of Arrows"] = 3, ["Rain of Steel"] = 3 }
local function targetsOf(out)
  local act = S.mainActiveSkill()
  local ge = act and act.activeEffect and act.activeEffect.grantedEffect
  local g = S.mainGroup().gemList[1].gemData
  local tags = g and g.tags or {}
  if ge and SEEK[ge.name] then return SEEK[ge.name] end
  local t = 1
  -- Un golpe cuerpo a cuerpo (Strike) da a uno, salvo que la parte elegida sea un área que dura (disco de Sandblast).
  local v = CURJOB and CURJOB.variant
  local ss = v and data.skills[v.effect] and data.skills[v.effect].statSets[v.set]
  local lasting = ss and ss.baseFlags and ss.baseFlags.area and ss.baseFlags.duration
  if tags.area and (not tags.strike or lasting) and out.AreaOfEffectRadius then
    t = math.max(t, 0.25 * math.pi * (out.AreaOfEffectRadius / 10) ^ 2)
  end
  if out.ProjectileCount then
    local extra = math.min((out.PierceCount or 0) + (out.ChainMax or 0) + (out.ForkCountMax or 0), 4)
    t = math.max(t, (1 + (out.ProjectileCount - 1) * 0.5) * (1 + extra * 0.5))
  end
  return math.min(t, 10)
end
-- Segundos en limpiar un grupo tipo (25 normales y un raro); misma fórmula y supuestos que optimizer/realistic.py.
local PACK, PACK_LIFE, RARE_LIFE = 25, 32956 * 3, 32956 * 40
local function clearTime(dps, speed, t)
  speed = math.min(math.max(speed or 1, 0.1), 30)
  t = math.min(math.max(t or 1, 1), 10)
  return PACK / t * math.max(1, PACK_LIFE / (dps / speed)) / speed + math.max(1 / speed, RARE_LIFE / dps)
end
local function survival(out)
  local function m(x) return -math.log(1 - math.min(math.max(x, 0), 0.9)) end
  return 0.5 * m((out.EvadeChance or 0) / 100) + m((out.EffectiveBlockChance or out.BlockChance or 0) / 100)
end
-- El golpe máximo necesita la parte defensiva del cálculo (medido: no cuesta más tiempo).
S.FAST.skipEHP, S.TREE_FAST.skipEHP, S.FAST.requirementsGems = nil, nil, nil
-- Por debajo del golpe mínimo: 3·ln, más un escalón corto (5·ln en el último 15 %) para que ninguna build se
-- quede a las puertas (5.500 de 6.000) y luego la lista final la descarte.
local function hitPenalty(w)
  local x = math.max(0, math.log(MINHIT / w))
  return 3 * x + 5 * math.min(x, 0.15)
end
S.HOOK.objective = function(out)
  updateExclude()
  local w = worstHit(out)
  local v = math.log(S.dpsOf(out) + 1) - attrPenalty(out) - resPenalty(out) - spiritPenalty(out) - costPenalty(out) - sustainPenalty(out)
            - hitPenalty(w)
  if MODE == "defense" then
    return v + S.LAMBDA * math.log(S.poolOf(out) + 1) + 1.5 * math.log(w) + survival(out)
  end
  if MODE == "area" then
    local dps = S.dpsOf(out) + 1
    v = v - 0.85 * math.log(dps) - math.log(clearTime(dps, out.Speed, targetsOf(out)))
  end
  return v + S.LAMBDA * math.log(S.poolOf(out) + 1)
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

local RUNES_ON = {}   -- ranura → líneas "Sockets:"/"Rune:" de las runas ya elegidas
-- Catalizadores (calidad 20 en anillos, amuletos y joyas): suben un 20 % los mods de su tipo. Son baratos.
local CATALYSTS = { "Flesh", "Carapace", "Uul-Netol's", "Xoph's", "Tul's", "Esh's", "Chayula's", "Reaver", "Sibilant", "Skittering", "Adaptive" }
local CATALYST_TYPE = { Amulet = true, Ring = true, Jewel = true }
local CAT_ON = {}   -- ranura → catalizador elegido
local function rareItem(base, mods, budget, slot, cat)
  local lines = { "Rarity: RARE", "Fase2", base.name }
  cat = cat or CAT_ON[slot]
  if not CATALYST_TYPE[base.type] then cat = nil end
  if cat then lines[#lines + 1] = "Catalyst: " .. cat; lines[#lines + 1] = "CatalystQuality: 20" end
  if base.weapon or base.armour then lines[#lines + 1] = "Quality: 20" end
  for _, l in ipairs(RUNES_ON[slot] or {}) do lines[#lines + 1] = l end
  local imp = {}
  for l in ((base.implicit or "") .. "\n"):gmatch("(.-)\n") do
    if l ~= "" and not l:match("^Grants Skill") then imp[#imp + 1] = rollLine(l, 0.5) end
  end
  if #imp > 0 then
    lines[#lines + 1] = "Implicits: " .. #imp
    for _, l in ipairs(imp) do lines[#lines + 1] = l end
  end
  for _, m in ipairs(mods) do
    local tag = cat and m.modTags and #m.modTags > 0 and "{tags:" .. table.concat(m.modTags, ",") .. "}" or ""
    for _, l in ipairs(modLines(m, budget)) do lines[#lines + 1] = tag .. l end
  end
  return S.makeItem(table.concat(lines, "\n"))
end

---------------------------------------------------------------------------
-- Evaluación con una pieza sustituida (sin reconstruir la build)
---------------------------------------------------------------------------
local calc, calcBase
local function resetCalc()
  S.fullRecalc()
  calc, calcBase = S.freshCalc()
end
-- Al cambiar una pieza no se puede reutilizar la parte de objetos (requirementsItems).
local ITEM_FAST = { nodeAlloc = true, requirementsGems = true }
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
  -- Volver a poner el mismo único cambiaría su id y PoB recrearía el grupo de la habilidad que da: se deja el que hay.
  local cs = build.itemsTab.slots[slot]
  local cur = cs and build.itemsTab.items[cs.selItemId]
  if cur and cur.rarity == "UNIQUE" and item.rarity == "UNIQUE" and cur.title == item.title and #(cur.runes or {}) == #(item.runes or {})
     and #(cur.grantedSkills or {}) > 0 then return end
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
    -- Bases que solo llevan únicos que dan habilidad (Aberrant Sledge, Conscripted Instrument…).
    if not baseByName[name] then
      for _, b in pairs(data.itemBases) do if b.name == name then baseByName[name] = b break end end
    end
  end
  return baseByName[name] or nil
end

---------------------------------------------------------------------------
-- Variantes de los únicos (legados de Mageblood, habilidad de Prism of Belief…): se elige la mejor
-- para esta build. PoB los trae con la primera variante.
---------------------------------------------------------------------------
local ALTS = { "variantAlt", "variantAlt2", "variantAlt3", "variantAlt4", "variantAlt5" }
local ALT_HAS = { "hasAltVariant", "hasAltVariant2", "hasAltVariant3", "hasAltVariant4", "hasAltVariant5" }
local PRICE_FLOOR = { ["Prism of Belief"] = 5 }   -- el precio de poe.ninja es el de cualquier habilidad; la buena cuesta más (estimado)
local function realVariants(it)
  local l = {}
  for i, n in ipairs(it.variantList or {}) do
    if not n:match("^Pre ") and not n:match("^Current") then l[#l + 1] = i end
  end
  return l
end
-- Un único caro tiene que notarse: Mageblood (440 div) por un 0,3 % no lo compra nadie. 440 div piden al menos un 6 %.
local function worthIt(cost)
  return cost > 5 and 0.01 * math.log(1 + cost) or 1e-6
end
local VCACHE = {}   -- por trabajo: variantes que cuentan para esta build y la última elección
local TOPV = 10
local function bestVariantItem(slot, it, v0)
  local vars = realVariants(it)
  if #vars < 2 or #vars > 150 and it.title ~= "Prism of Belief" then return it, v0 end
  if it.title == "Prism of Belief" then
    local want
    for _, i in ipairs(vars) do if it.variantList[i] == (S.mainGroup().gemList[1].nameSpec) then want = i end end
    if not want then return it, v0 end
    vars = { want }
  end
  local new = S.makeItem(it.raw)
  local keys = { "variant" }
  for i, h in ipairs(ALT_HAS) do if new[h] then keys[#keys + 1] = ALTS[i] end end
  local function set(k, i) new[k] = i; new:BuildAndParseRaw() end
  if #vars == 1 then
    set("variant", vars[1]); return new, evalItem(slot, new)
  end
  local dup = it.raw:match("Allow Duplicate Variants: true")
  local function kindOf(i) return it.variantList[i]:match("^(Prefix)") or it.variantList[i]:match("^(Suffix)") end
  local function legal(k, i)
    local same = 0
    for _, o in ipairs(keys) do
      if o ~= k then
        if new[o] == i and not dup then return false end
        if kindOf(i) and kindOf(new[o]) == kindOf(i) then same = same + 1 end
      end
    end
    return same < 2
  end
  local c = VCACHE[it.title]
  if not c then
    c = { top = vars }
    if #vars > TOPV then
      local l = {}
      for _, i in ipairs(vars) do set("variant", i); l[#l + 1] = { i = i, v = evalItem(slot, new) } end
      table.sort(l, function(a, b) return a.v > b.v or (a.v == b.v and a.i < b.i) end)
      c.top = {}
      -- los mejores de cada clase (prefijo/sufijo), para que siempre haya con qué rellenar
      local cnt = {}
      for _, e in ipairs(l) do
        local k = kindOf(e.i) or "x"
        if (cnt[k] or 0) < (k == "x" and TOPV or 6) then cnt[k] = (cnt[k] or 0) + 1; c.top[#c.top + 1] = e.i end
      end
      -- salida legal: los mejores sin repetir y con 2 prefijos y 2 sufijos como mucho
      for _, k in ipairs(keys) do new[k] = 0 end
      for _, k in ipairs(keys) do
        for _, i in ipairs(c.top) do
          local used = 0
          for _, o in ipairs(keys) do if new[o] ~= 0 and kindOf(i) and kindOf(new[o]) == kindOf(i) then used = used + 1 end; if new[o] == i and not dup then used = 9 end end
          if used < 2 then new[k] = i break end
        end
      end
      c.sel = {}
      for _, k in ipairs(keys) do c.sel[k] = new[k] ~= 0 and new[k] or it[k] end
    end
    VCACHE[it.title] = c
  end
  if c.sel then for k, i in pairs(c.sel) do new[k] = i end; new:BuildAndParseRaw() end
  local bestV = evalItem(slot, new)
  for _, k in ipairs(keys) do
    local keep = new[k]
    for _, i in ipairs(c.top) do
      if i ~= keep and (not kindOf(i) and dup or legal(k, i)) then
        set(k, i)
        local v = evalItem(slot, new)
        if v > bestV + 1e-6 then bestV, keep = v, i end
      end
    end
    set(k, keep)
  end
  c.sel = {}
  for _, k in ipairs(keys) do c.sel[k] = new[k] end
  return new, bestV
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
  local isJ = base.type == "Jewel"
  local maxSide = isJ and 2 or 3
  for _ = 1, (isJ and NMODS_JEWEL or NMODS)[budget] do
    local bestM, bestV, tried = nil, nil, 0
    for _, c in ipairs(single) do
      local m = c.m
      if not used[m.group] and ((m.type == "Prefix" and nPre < maxSide) or (m.type == "Suffix" and nSuf < maxSide)) then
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
  local out = rareItem(base, chosen, budget, slot)
  if CATALYST_TYPE[base.type] and #chosen > 0 then
    local bestC = CAT_ON[slot]
    for _, c in ipairs(CATALYSTS) do
      if c ~= bestC then
        local it = rareItem(base, chosen, budget, slot, c)
        local v = evalItem(slot, it)
        if v > cur + 1e-6 then out, cur, bestC = it, v, c end
      end
    end
    CAT_ON[slot] = bestC
  end
  return out, cur, chosen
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
local function uniquesFor(slot, baseName, flagState)
  if slot == "Weapon 1" and not baseName then return {} end
  local key = slot == "Weapon 1" and (slot .. "|" .. tostring(baseName)) or slot
  if not uniqueCache[key] then
    local list, wb = {}, slot == "Weapon 1" and findBase(baseName)
    for _, it in pairs(main.uniqueDB.list) do
      if uniqueOK(it) then
        if wb then
          if it.base.type == wb.type and it.base.subType == wb.subType then list[#list + 1] = it end
        elseif slot == "Weapon 2" then
          if it.base.weapon or it.base.armour or it.base.type == "Quiver" or it.base.type == "Focus" or it.base.type == "Sceptre" then
            list[#list + 1] = it
          end
        elseif it.base.type == SLOT_TYPE[slot] then
          list[#list + 1] = it
        end
      end
    end
    table.sort(list, function(a, b) return a.title < b.title end)
    uniqueCache[key] = list
  end
  -- Solo lo que el juego deja poner ahí con el equipo actual (frasco de maná en su ranura, escudo con
  -- arma de una mano o Giant's Blood…).
  local ok = {}
  for _, it in ipairs(uniqueCache[key]) do
    -- Cradle of Blood solo se carga con habilidades que cuestan vida: sin coste de vida no hace nada.
    local useless = it.title == "Cradle of Blood" and (build.calcsTab.mainOutput.LifeCost or 0) <= 0
    if build.itemsTab:IsItemValidForSlot(it, slot, nil, flagState) and not useless then ok[#ok + 1] = it end
  end
  return ok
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
    local c = CAT_ON["Jewel " .. sock.id]
    if it and (not bestV or v > bestV) then bestBase, bestMods, bestV, CAT_ON.Jewel = bn, mods, v, c end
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
        if cost then cost = math.max(cost, PRICE_FLOOR[it.title] or 0) end
        if cost and not used[it.title] and spent + cost <= CAP[budget] and build.itemsTab:IsItemValidForSlot(it, slot) then
          local v
          it, v = bestVariantItem(slot, it, evalItem(slot, it))
          if v > cur + worthIt(cost) and (not bestV or v > bestV) then bestIt, bestV, bestP = it, v, cost end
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
-- Antes de rehacer el árbol: las mejores joyas únicas van a los huecos más cercanos, para que el árbol
-- valore cada hueco con lo que de verdad llevará (una joya rara media casi nunca paga el camino).
local function seedJewels(budget, prices, spent, proto)
  local sock, tmp
  for _, n in ipairs(socketNodes()) do if n.alloc then sock = n break end end
  if not sock then
    for _, n in ipairs(socketNodes()) do
      if n.path and #n.path > 0 and (not sock or #n.path < #sock.path) then sock = n end
    end
    if not sock then return end
    build.spec:AllocNode(sock); tmp = sock
  end
  local slot = "Jewel " .. sock.id
  resetCalc()
  local ref = evalItem(slot, rareItem(proto.base, proto.mods, budget, "Jewel"))
  local held = {}
  for _, n in ipairs(socketNodes()) do
    local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
    if it and it.rarity == "UNIQUE" then held[it.title] = true end
  end
  local l = {}
  for _, it in ipairs(uniqueJewelList()) do
    local cost = prices[it.title] or (budget == "caro" and 0 or nil)
    if cost then cost = math.max(cost, PRICE_FLOOR[it.title] or 0) end
    if cost and not held[it.title] and spent + cost <= CAP[budget] and build.itemsTab:IsItemValidForSlot(it, slot) then
      local b, v = bestVariantItem(slot, it, evalItem(slot, it))
      if v > ref + 0.01 then l[#l + 1] = { it = b, v = v, p = cost } end
    end
  end
  table.sort(l, function(a, b) return a.v > b.v or (a.v == b.v and a.it.title < b.it.title) end)
  if os.getenv("DBG") then for i = 1, math.min(8, #l) do io.stderr:write("SEED ", l[i].it.title, " ", l[i].v - ref, "\n") end io.stderr:write("SEED rara ", ref - S.objective(calcBase), "\n") end
  if tmp then build.spec:DeallocNode(tmp) end
  local socks = {}
  for _, n in ipairs(socketNodes()) do
    local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
    if not (it and it.rarity == "UNIQUE") and (n.alloc or n.path and #n.path > 0) then socks[#socks + 1] = { n = n, d = n.alloc and 0 or #n.path } end
  end
  table.sort(socks, function(a, b) return a.d < b.d or (a.d == b.d and a.n.id < b.n.id) end)
  local k = 1
  for _, c in ipairs(l) do
    if not socks[k] then break end
    if spent + c.p <= CAP[budget] then
      equip("Jewel " .. socks[k].n.id, S.makeItem(c.it.raw))
      spent = spent + c.p; k = k + 1
    end
  end
end
-- Las joyas sembradas en huecos que el árbol no cogió se quitan; las demás se cuentan.
local function countSeeded(prices, before)
  local cost, got = 0, {}
  for _, n in ipairs(socketNodes()) do
    local sl = build.itemsTab.slots["Jewel " .. n.id]
    local it = build.itemsTab.items[sl.selItemId or 0]
    if it and it.rarity == "UNIQUE" and not before[it.title] then
      if n.alloc then
        cost = cost + math.max(prices[it.title] or 0, PRICE_FLOOR[it.title] or 0); got[#got + 1] = it.title
      else sl:SetSelItemId(0) end
    end
  end
  return cost, got
end
local function heldJewels()
  local l = {}
  for _, n in ipairs(socketNodes()) do
    local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
    if it and it.rarity == "UNIQUE" then l[it.title] = true end
  end
  return l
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
-- Rhoa Mount fuera: solo salía como soporte de exposición/marchitar, y montado no se juega cuerpo a cuerpo.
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
      if g.tags.persistent and g.name ~= "Blasphemy" and g.name ~= "Rhoa Mount" then PERSIST[#PERSIST + 1] = g end
      if g.tags.curse then CURSES[#CURSES + 1] = g end
    end
  end
  table.sort(PERSIST, function(a, b) return a.name < b.name end)
  table.sort(CURSES, function(a, b) return a.name < b.name end)
  return PERSIST, CURSES
end

-- levels: nivel de cada gema; sin él, el más alto cuyos requisitos de atributos se cumplen.
local function addGroup(gems, levels)
  local list = {}
  for i, g in ipairs(gems) do
    local e = S.gemEntry(g)
    e.level, e.quality = levels and levels[i] or g.naturalMaxLevel or 20, 20
    list[i] = e
  end
  local group = { label = "fase2", enabled = true, gemList = list }
  table.insert(build.skillsTab.socketGroupList, group)
  build.skillsTab:ProcessSocketGroup(group)
  if not levels then
    local out = build.calcsTab.mainOutput
    for _, e in ipairs(list) do
      while e.level > 1 and ((e.reqStr or 0) > (out.Str or 0) or (e.reqDex or 0) > (out.Dex or 0) or (e.reqInt or 0) > (out.Int or 0)) do
        e.level = e.level - 1
        build.skillsTab:ProcessSocketGroup(group)
      end
    end
  end
  return group
end

local function removeGroup(group)
  local l = build.skillsTab.socketGroupList
  for i = #l, 1, -1 do if l[i] == group then table.remove(l, i) end end
end

local EVAL_FAST = {}
local function evalNow()
  local calc = build.calcsTab:GetMiscCalculator()
  return S.objective(calc(nil, true, EVAL_FAST))
end

local spiritGroups = {}
-- La calculadora rápida guarda la configuración de cuando se creó: tras cambiarla hay que rehacerla.
local function configChanged()
  build.configTab:BuildModList()
  build.calcsTab.miscCalculator = { S.freshCalc() }
end
-- Habilidades de apoyo que no gastan Espíritu: una marca, una maldición lanzada a mano y un grito de guerra.
local WARCRIES = { "Infernal Cry", "Seismic Cry", "Ancestral Cry", "Fortifying Cry" }
local MARKS = { "Sniper's Mark", "Freezing Mark", "Voltaic Mark" }
local GROUP_SUPPORTS = { barato = 2, medio = 3, caro = 5 }
local function isLineage(g) return g.tags and g.tags.lineage end
local function setWarcry()
  local on
  for _, g in ipairs(build.skillsTab.socketGroupList) do
    local d = g.gemList[1] and g.gemList[1].gemData
    if d and d.tags and d.tags.warcry and g.enabled then on = true end
  end
  if (build.configTab.input.conditionUsedWarcryRecently or false) ~= (on or false) then
    build.configTab.input.conditionUsedWarcryRecently = on
    configChanged()
  end
end
-- Grupos que crea un nodo de ascensión (Into the Breach…): también admiten soportes.
local function treeGroups()
  local l = {}
  for _, g in ipairs(build.skillsTab.socketGroupList) do
    if tostring(g.source or ""):match("^Tree") and g ~= S.mainGroup() and g.gemList[1] then l[#l + 1] = g end
  end
  return l
end
local function clearTreeSupports()
  for _, g in ipairs(treeGroups()) do
    for i = #g.gemList, 2, -1 do g.gemList[i] = nil end
    build.skillsTab:ProcessSocketGroup(g)
  end
end
local function describe(grp, tree)
  local nm = {}
  for i, e in ipairs(grp.gemList) do nm[i] = (e.nameSpec or "?") .. " (nv. " .. (e.level or 1) .. ")" end
  return (tree and "@" or "") .. table.concat(nm, " + ")
end
-- Soportes de un grupo de apoyo que suben el objetivo (Direstrike, Dialla's Desire, Uhtred's Omen…).
local function supportGroup(grp, n, usedLineage)
  S.fullRecalc()
  local act = grp.displaySkillList and grp.displaySkillList[1]
  if not act then return end
  local fam, pool = {}, {}
  for i = 2, #grp.gemList do if grp.gemList[i].gemData then fam[S.family(grp.gemList[i].gemData)] = true; n = n - 1 end end
  local base = evalNow()
  local function try(g)
    grp.gemList[#grp.gemList + 1] = S.gemEntry(g)
    build.skillsTab:ProcessSocketGroup(grp)
    local ok, v = pcall(evalNow)
    grp.gemList[#grp.gemList] = nil
    build.skillsTab:ProcessSocketGroup(grp)
    return ok and v or -math.huge
  end
  for _, g in ipairs(S.allSupports()) do
    if not (isLineage(g) and usedLineage[g.name]) and calcLib.canGrantedEffectSupportActiveSkill(g.grantedEffect, act) then
      local v = try(g)
      if v > base + 0.003 then pool[#pool + 1] = { g = g, v = v } end
    end
  end
  table.sort(pool, function(a, b) return a.v > b.v or (a.v == b.v and a.g.name < b.g.name) end)
  for _ = 1, n do
    local best, bestV
    for k = 1, math.min(8, #pool) do
      local g = pool[k].g
      if not fam[S.family(g)] then
        local v = try(g)
        if v > base + 0.003 and (not bestV or v > bestV) then best, bestV = g, v end
      end
    end
    if not best then break end
    grp.gemList[#grp.gemList + 1] = S.gemEntry(best)
    build.skillsTab:ProcessSocketGroup(grp)
    fam[S.family(best)] = true
    if isLineage(best) then usedLineage[best.name] = true end
    base = bestV
  end
end

-- Cargas: solo valen si algo las genera. Fuente general: Sniper's Mark o Combat Frenzy (frenesí) y, con Charge
-- Profusion II, cargas de los tres tipos (así las sacan las builds reales con Engage). Lo que no se use se apaga.
local CHARGES = { "useFrenzyCharges", "usePowerCharges", "useEnduranceCharges" }
local GENERATORS = { ["Sniper's Mark"] = true, ["Combat Frenzy"] = true, ["Engage"] = true, ["Siphoning Strike"] = true,
  ["Killing Palm"] = true, ["Lingering Illusion"] = true, ["Magma Barrier"] = true, ["Disengage"] = true }
local function setCharge(k, on)
  build.configTab.input[k] = on or nil
  configChanged()
end
local function justifyCharges(kind, have)
  local base, worth = evalNow(), {}
  for _, k in ipairs(CHARGES) do
    if build.configTab.input[k] then
      setCharge(k, false)
      worth[k] = base - evalNow() > 0.01
      setCharge(k, worth[k])
    end
  end
  if not (worth.useFrenzyCharges or worth.usePowerCharges or worth.useEnduranceCharges) then return end
  local grp
  for _, g in ipairs(spiritGroups) do if GENERATORS[g.gemList[1].nameSpec] then grp = g end end
  if not grp then
    local names = kind.mark and { "Combat Frenzy" } or { "Sniper's Mark", "Combat Frenzy" }
    local bv
    for _, nm in ipairs(names) do
      local g = addGroup({ S.gemByName(nm) })
      local v = evalNow()
      removeGroup(g)
      if not bv or v > bv then bv, grp = v, nm end
    end
    local off = {}
    for _, k in ipairs(CHARGES) do off[k] = build.configTab.input[k]; build.configTab.input[k] = nil end
    configChanged()
    local without = evalNow()
    for k, v in pairs(off) do build.configTab.input[k] = v end
    configChanged()
    if bv <= without then
      for _, k in ipairs(CHARGES) do setCharge(k, false) end
      return
    end
    have[grp] = true
    grp = addGroup({ S.gemByName(grp) })
    spiritGroups[#spiritGroups + 1] = grp
  end
  if worth.usePowerCharges or worth.useEnduranceCharges then
    grp.gemList[#grp.gemList + 1] = S.gemEntry(S.gemByName("Charge Profusion II"))
    build.skillsTab:ProcessSocketGroup(grp)
  end
end

local function searchSpirit(maxGroups, budget)
  for _, k in ipairs(CHARGES) do build.configTab.input[k] = true end
  configChanged()
  for _, g in ipairs(spiritGroups) do removeGroup(g) end
  spiritGroups = {}
  clearTreeSupports()
  setWarcry()
  local persist, curses = persistentLists()
  local blas = S.gemByName("Blasphemy")
  local have, kind = {}, {}
  for _ = 1, maxGroups do
    local base = evalNow()
    local best, bestV, bestK
    local cands = {}
    for _, g in ipairs(persist) do
      -- Un solo estandarte plantado a la vez.
      local banner = g.tags.banner and "banner" or nil
      if not have[g.name] and not (banner and kind.banner) then cands[#cands + 1] = { g, kind = banner } end
    end
    if not kind.curse then
      for _, c in ipairs(curses) do
        cands[#cands + 1] = { c, kind = "curse" }
        if blas then cands[#cands + 1] = { blas, c, kind = "curse" } end
      end
    end
    for k, list in pairs({ mark = MARKS, warcry = WARCRIES }) do
      if not kind[k] then for _, nm in ipairs(list) do local g = S.gemByName(nm); if g then cands[#cands + 1] = { g, kind = k } end end end
    end
    for _, cand in ipairs(cands) do
      local grp = addGroup(cand)
      setWarcry()
      local ok, v = pcall(evalNow)
      removeGroup(grp)
      setWarcry()
      if ok and v > base + 0.005 and (not bestV or v > bestV) then best, bestV, bestK = cand, v, cand.kind end
    end
    if not best then break end
    spiritGroups[#spiritGroups + 1] = addGroup(best)
    setWarcry()
    for _, g in ipairs(best) do have[g.name] = true end
    if bestK then kind[bestK] = true end
  end
  justifyCharges(kind, have)
  local used = {}
  for i = 2, #S.mainGroup().gemList do
    local g = S.mainGroup().gemList[i].gemData
    if g and isLineage(g) then used[g.name] = true end
  end
  local picked = {}
  local tg = treeGroups()
  for _, g in ipairs(tg) do supportGroup(g, GROUP_SUPPORTS[budget] or 3, used) end
  for _, g in ipairs(spiritGroups) do supportGroup(g, GROUP_SUPPORTS[budget] or 3, used) end
  for _, g in ipairs(spiritGroups) do picked[#picked + 1] = describe(g) end
  for _, g in ipairs(tg) do if #g.gemList > 1 then picked[#picked + 1] = describe(g, true) end end
  return picked
end
-- Lo que ya llevaba solo se cambia si la búsqueda nueva es mejor.
local lastPicked
local function chooseSpirit(maxGroups, budget)
  local before, v0 = {}, nil
  local tg = {}
  if #spiritGroups > 0 and lastPicked then
    build.calcsTab.miscCalculator = { S.freshCalc() }
    v0 = evalNow()
    for _, g in ipairs(spiritGroups) do before[#before + 1] = { g = g, gems = { unpack(g.gemList) } } end
    for _, g in ipairs(treeGroups()) do tg[#tg + 1] = { g = g, gems = { unpack(g.gemList) } } end
    for _, k in ipairs(CHARGES) do before[k] = build.configTab.input[k] end
  end
  local old = lastPicked
  local picked = searchSpirit(maxGroups, budget)
  if v0 then
    S.fullRecalc()
    build.calcsTab.miscCalculator = { S.freshCalc() }
    if evalNow() < v0 - 1e-4 then
      for _, g in ipairs(spiritGroups) do removeGroup(g) end
      spiritGroups = {}
      for _, b in ipairs(before) do
        b.g.gemList = b.gems
        table.insert(build.skillsTab.socketGroupList, b.g)
        build.skillsTab:ProcessSocketGroup(b.g)
        spiritGroups[#spiritGroups + 1] = b.g
      end
      for _, b in ipairs(tg) do b.g.gemList = b.gems; build.skillsTab:ProcessSocketGroup(b.g) end
      for _, k in ipairs(CHARGES) do build.configTab.input[k] = before[k] end
      setWarcry()
      configChanged()
      picked = old
    end
  end
  lastPicked = picked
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

-- Asigna un nodo con su camino y devuelve una función que lo deshace del todo.
local function tempAlloc(node)
  if node.alloc then return function() end end
  local before = {}
  for id in pairs(build.spec.allocNodes) do before[id] = true end
  build.spec:AllocNode(node)
  return function()
    for id, n in pairs(build.spec.allocNodes) do
      if not before[id] then n.alloc = false; build.spec.allocNodes[id] = nil end
    end
    build.spec:BuildAllDependsAndPaths()
  end
end
local PROTO = {}
local function validBase(b, slot)
  PROTO[b.name] = PROTO[b.name] or S.makeItem("Rarity: NORMAL\n" .. b.name)
  return build.itemsTab:IsItemValidForSlot(PROTO[b.name], slot)
end
-- Mejores bases (una por tipo y subtipo) que se pueden llevar en la mano secundaria ahora mismo.
local function offhandBases(mb)
  local best = {}
  for _, b in pairs(data.itemBases) do
    local kind = b.type == "Quiver" or b.type == "Focus" or b.type == "Sceptre" or b.armour ~= nil
                 or (b.weapon and mb and b.type == mb.type and b.subType == mb.subType)
    if kind and not S.oddBase(b) and (b.req and b.req.level or 0) <= S.LEVEL then
      local k = b.type .. "|" .. tostring(b.subType)
      local c = best[k]
      local lv, cl = b.req and b.req.level or 0, c and c.req and c.req.level or 0
      if (not c or lv > cl or (lv == cl and b.name < c.name)) and validBase(b, "Weapon 2") then best[k] = b end
    end
  end
  local l = {}
  for _, b in pairs(best) do l[#l + 1] = b.name end
  table.sort(l)
  return l
end
local function canGiantsBlood(mb)
  return mb.tags and mb.tags.twohand and (mb.tags.axe or mb.tags.mace or mb.tags.sword)
end

-- Prueba los mismos mods en todas las bases del mismo tipo (implícitos distintos) y se queda la mejor.
local function tryBases(slot, budget, base, mods, cur)
  local bestB, bestV = base, cur
  for _, b in pairs(data.itemBases) do
    if b.type == base.type and b.subType == base.subType and b.name ~= base.name and not S.oddBase(b)
       and (b.req and b.req.level or 0) <= S.LEVEL then
      local v = evalItem(slot, rareItem(b, mods, budget, slot))
      if v > bestV + 1e-6 or (v == bestV and b.name < bestB.name) then bestB, bestV = b, v end
    end
  end
  return bestB, bestV
end
local ARMOUR_SLOT = { Helmet = true, ["Body Armour"] = true, Gloves = true, Boots = true }
local function topArmourBases(slot)
  local best = {}
  for _, b in pairs(data.itemBases) do
    if b.type == slot and b.subType and not S.oddBase(b) and (b.req and b.req.level or 0) <= S.LEVEL then
      local c = best[b.subType]
      local lv, cl = b.req and b.req.level or 0, c and c.req and c.req.level or 0
      if not c or lv > cl or (lv == cl and b.name < c.name) then best[b.subType] = b end
    end
  end
  return best
end

---------------------------------------------------------------------------
-- Runas, núcleos e ídolos en los huecos de armas y armaduras (raros y únicos)
---------------------------------------------------------------------------
local RUNE_CAP = { barato = 0.3, medio = 3, caro = 1e9 }
local function runeText(n, names)
  local l = { "Sockets: " .. string.rep("S ", n):sub(1, -2) }
  for i = 1, n do l[#l + 1] = "Rune: " .. (names[i] or "None") end
  return l
end
local function withRunes(raw, n, names)
  local it = new("Item"):Item(raw)
  it.sockets, it.runes, it.itemSocketCount = {}, {}, n
  for i = 1, n do it.sockets[i] = { group = 0 }; it.runes[i] = names[i] or "None" end
  it:UpdateRunes()
  it:BuildAndParseRaw()
  return it
end
local function chooseRunes(budget, runePrices, log, skipSlot)
  local RSLOTS = { "Weapon 1", "Weapon 2", "Helmet", "Body Armour", "Gloves", "Boots" }
  local function each(fn)
    for _, slot in ipairs(RSLOTS) do
      local s = build.itemsTab.slots[slot]
      local it = s and build.itemsTab.items[s.selItemId]
      for _, name in ipairs(it and it.runes or {}) do if name ~= "None" then fn(slot, name) end end
    end
  end
  for _, slot in ipairs({ "Weapon 1", "Weapon 2", "Helmet", "Body Armour", "Gloves", "Boots" }) do
    local s = build.itemsTab.slots[slot]
    local cur = s and build.itemsTab.items[s.selItemId]
    local lim = cur and cur.base.socketLimit or 0
    if lim > 0 and not cur.corrupted and slot ~= skipSlot then
      local n = math.max(1, lim - (budget == "caro" and 1 or 2))
      if cur.rarity == "UNIQUE" then n = math.max(n - (budget == "caro" and 1 or 0), 1) end
      local bt, st = cur:GetSocketedAugmentTypes()
      resetCalc()
      local limited = {}
      each(function(sl, name) if sl ~= slot then limited[name] = true end end)
      local names, curV = {}, S.objective(calcBase)
      local cands = {}
      for name, r in pairs(data.itemMods.Runes) do
        local m = r[bt] or r[st]
        local p = runePrices[name]
        if m and ((p and p <= RUNE_CAP[budget]) or (not p and budget == "caro" and false))
           and (cur.rarity ~= "UNIQUE" or m.canSocketInUniqueItems ~= false) and (m.levelReq or 0) <= S.LEVEL
           and not (m.limit and limited[name]) then
          local ok, it = pcall(withRunes, cur.raw, n, { name })
          if ok then cands[#cands + 1] = { name = name, m = m, p = p or 0, v = evalItem(slot, it) } end
        end
      end
      table.sort(cands, function(a, b) return a.v > b.v or (a.v == b.v and a.name < b.name) end)
      for i = 1, n do
        local bestC, bestV
        for k = 1, math.min(i == 1 and 1 or 6, #cands) do
          local c = cands[k]
          if not (c.m.limit and limited[c.name]) then
            local trial = { unpack(names) }
            trial[i] = c.name
            local v = i == 1 and c.v or evalItem(slot, withRunes(cur.raw, n, trial))
            if v > curV + 1e-6 and (not bestV or v > bestV) then bestC, bestV = c, v end
          end
        end
        if not bestC then break end
        names[i], curV = bestC.name, bestV
        if bestC.m.limit then limited[bestC.name] = true end
      end
      if #names > 0 then
        equip(slot, withRunes(cur.raw, n, names))
        if cur.rarity ~= "UNIQUE" then RUNES_ON[slot] = runeText(n, names) end
        log[#log + 1] = "runas " .. slot .. ": " .. table.concat(names, ", ")
      end
    end
  end
  local total = 0
  each(function(_, name) total = total + (runePrices[name] or 0) end)
  return total
end

-- Corrupción de los raros: un implícito de corrupción (+1 a cargas de frenesí máximas, +1 a gemas…) en presupuestos
-- medio y caro. El precio es una estimación: una pieza ya corrompida con el implícito bueno.
local CORR_PRICE = { medio = 3, caro = 10 }
local function corrupted(raw, line)
  local it = S.makeItem(raw)
  table.insert(it.enchantModLines, { line = line, enchant = true, modTags = {} })
  it.corrupted = true
  it:BuildAndParseRaw()
  return S.makeItem(it.raw)
end
local function chooseCorruptions(budget, spent, log)
  local price, total = CORR_PRICE[budget], 0
  if not price then return 0 end
  local left = budget == "caro" and #SLOTS or 3
  local l = {}
  for _, slot in ipairs(SLOTS) do
    local s = build.itemsTab.slots[slot]
    local cur = s and build.itemsTab.items[s.selItemId]
    if cur and (cur.rarity == "RARE" or cur.rarity == "UNIQUE" and budget == "caro") and not cur.corrupted then
      resetCalc()
      local v0, best = S.objective(calcBase), nil
      for id, m in pairs(data.itemMods.Corruption) do
        if modWeight(m, cur.base.tags or {}) > 0 then
          local ok, it = pcall(corrupted, cur.raw, rollLine(m[1], 0.5))
          if ok then
            local v = evalItem(slot, it)
            if v > v0 + 0.02 and (not best or v > best.v) then best = { slot = slot, it = it, v = v, g = v - v0, line = m[1] } end
          end
        end
      end
      if best then l[#l + 1] = best end
    end
  end
  table.sort(l, function(a, b) return a.g > b.g or (a.g == b.g and a.slot < b.slot) end)
  for _, b in ipairs(l) do
    if left > 0 and spent + total + price <= CAP[budget] then
      equip(b.slot, b.it)
      total, left = total + price, left - 1
      log[#log + 1] = string.format("corrupción %s: %s (+%.3f)", b.slot, b.line, b.g)
    end
  end
  return total
end

-- Ungüento: un notable del árbol en el amuleto (sin gastar puntos).
local function chooseAnoint(log)
  local s = build.itemsTab.slots["Amulet"]
  local am = s and build.itemsTab.items[s.selItemId]
  if not am or am.corrupted then return nil end
  resetCalc()
  local cur, bestN, bestV = S.objective(calcBase)
  local seen = {}
  for _, n in pairs(build.spec.nodes) do
    if n.type == "Notable" and n.recipe and not n.isQuestReward and not n.alloc and not n.ascendancyName and n.modKey and n.modKey ~= "" and not seen[n.modKey] then
      seen[n.modKey] = true
      local ok, out = pcall(calc, { addNodes = { [n] = true } }, true, S.TREE_FAST)
      if ok then
        local v = S.objective(out)
        if v > cur + 1e-6 and (not bestV or v > bestV) then bestN, bestV = n, v end
      end
    end
  end
  if not bestN then return nil end
  local it = new("Item"):Item(am.raw)
  table.insert(it.enchantModLines, 1, { enchant = true, line = "Allocates " .. bestN.dn })
  it:BuildAndParseRaw()
  equip("Amulet", it)
  log[#log + 1] = string.format("ungüento: %s (+%.3f)", bestN.dn, bestV - cur)
  return bestN.dn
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

-- Una clave (Giant's Blood…) puede salir de la joya Flesh Crucible en un hueco cercano en vez de ir a buscarla al árbol.
function keystoneJewel(name, dist, budget, prices)
  local price = prices["Flesh Crucible"]
  if not price or price > CAP[budget] / 2 then return nil end
  for _, it in pairs(main.uniqueDB.list) do
    if it.title == "Flesh Crucible" then
      local v, mal
      for i, vn in ipairs(it.variantList or {}) do
        if vn == name then v = i end
        if vn:match("less Movement Speed") then mal = i end
      end
      if not v then return nil end
      local best
      for _, n in ipairs(socketNodes()) do
        local d = n.alloc and 0 or n.path and #n.path > 0 and #n.path or 99
        if d < 99 and (not best or d < best.d) then best = { n = n, d = d } end
      end
      if not best or best.d >= dist then return nil end
      if not best.n.alloc then build.spec:AllocNode(best.n) end
      local new = S.makeItem(it.raw)
      new.variant, new.variantAlt = mal, v; new:BuildAndParseRaw()
      equip("Jewel " .. best.n.id, S.makeItem(new.raw))
      return { id = best.n.id, price = price }
    end
  end
end
-- Joyas únicas puestas de verdad y gasto real en únicos (el árbol puede soltar joyas de vueltas anteriores).
local function recount(uniques, prices)
  for slot in pairs(uniques) do if slot:match("^Joya") then uniques[slot] = nil end end
  local total = 0
  for _, n in ipairs(socketNodes()) do
    if n.alloc then
      local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
      if it and it.rarity == "UNIQUE" then uniques["Joya: " .. it.title] = it.title end
    end
  end
  for _, title in pairs(uniques) do total = total + math.max(prices[title] or 0, PRICE_FLOOR[title] or 0) end
  return total
end
local T_LAST
local function mark(name)
  local t = os.clock()
  if os.getenv("DBG") then io.stderr:write(string.format("TIME %-14s %6.1f s  obj %.3f puntos %d/%d\n", name, t - (T_LAST or t), S.objective(build.calcsTab.mainOutput), build.spec:CountAllocNodes(), S.LEVEL - 1 + build.acts[build.maxActs].questPoints)) end
  T_LAST = t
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
  local rareBase = {}
  for k, v in pairs(baseNames) do rareBase[k] = v end
  local log = {}
  forcedNodes, spiritGroups = {}, {}
  lastPicked = nil
  VCACHE = {}
  for k in pairs(CAT_ON) do CAT_ON[k] = nil end
  for k in pairs(RUNES_ON) do RUNES_ON[k] = nil end
  local runeSpent, anoint = 0, nil
  -- Sin soportes todavía (maldiciones): el equipo se elegiría a ciegas, solo por vida. Soportes primero y dos vueltas.
  local rounds = ROUNDS
  local noTree = #(job.tree or {}) == 0
  if #(job.supports or {}) == 0 then S.chooseSupports(); rounds = math.max(2, ROUNDS) end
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
  for _, name in ipairs(forced.nodes or {}) do
    local n
    for _, x in pairs(build.spec.nodes) do
      if x.dn == name and (not x.ascendancyName or x.ascendancyName == build.spec.curAscendClassName) then n = x break end
    end
    if not n then error("nodo forzado no encontrado: " .. name) end
    local jw = not n.alloc and keystoneJewel(name, #(n.path or {}), budget, prices)
    if jw then
      forcedNodes[jw.id] = true
      spent = spent + jw.price
      uniques["Joya: Flesh Crucible"] = "Flesh Crucible"
      log[#log + 1] = "forzado: " .. name .. " (con Flesh Crucible)"
    else
      if not n.alloc then build.spec:AllocNode(n) end
      forcedNodes[n.id] = true
      log[#log + 1] = "forzado: " .. name
    end
  end
  if #(forced.nodes or {}) > 0 then S.fullRecalc() end   -- p. ej. Giant's Blood antes que la segunda arma
  for _, f in ipairs(forced.items or {}) do
    local it
    for _, u in pairs(main.uniqueDB.list) do if u.title == f.name then it = u break end end
    if not it then error("único forzado no encontrado: " .. f.name) end
    if f.slot == "Jewel" then
      forcedJewels[#forcedJewels + 1] = it
    else
      local slot = f.slot
      if slot == "Ring 1" and locked["Ring 1"] then slot = "Ring 2" end
      local _, now = currentBase(slot)
      if not (now and now.title == it.title) then equip(slot, S.makeItem(it.raw)) end
      uniques[slot], locked[slot] = it.title, true
      baseNames[slot] = it.baseName
      spent = spent + (prices[it.title] or 0)
    end
    log[#log + 1] = "forzado: " .. f.name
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
  -- Antes de mirar el equipo: soportes y auras, con Espíritu de sobra. Sin esto la primera vuelta no sabía para qué sirve
  -- el Espíritu (elegía Kaom's Heart, que lo quita) ni qué estadísticas multiplican la rabia o las cargas.
  S.chooseSupports()
  SPIRIT_SLACK = 60
  spiritPicked = chooseSpirit(8, budget)
  S.fullRecalc()
  for round = 1, rounds do
    SPIRIT_SLACK = 0
    -- 1) Raros con mods reales. En la primera vuelta también se elige la base: tipo de defensa de la armadura
    -- (empezando por el cuerpo) e implícito de anillos, amuleto, cinturón y arma.
    local defType
    local order = {}
    if round == 1 then order[1] = "Body Armour" end
    for _, sl in ipairs(SLOTS) do if not (round == 1 and sl == "Body Armour") then order[#order + 1] = sl end end
    for _, slot in ipairs(order) do
      if not locked[slot] and baseNames[slot] and (not uniques[slot] or round > 1) then
        resetCalc()
        local had = uniques[slot]
        local cur = had and S.objective(calcBase)
        local bn = baseNames[slot]
        local bases = { had and rareBase[slot] or bn }
        if round == 1 and ARMOUR_SLOT[slot] then
          local tb = topArmourBases(slot)
          if slot == "Body Armour" then
            bases = {}
            for _, b in pairs(tb) do bases[#bases + 1] = b.name end
            table.sort(bases)
          elseif defType and tb[defType] and tb[defType].name ~= bases[1] then
            bases[2] = tb[defType].name
          end
        end
        local it, v, mods, base
        for _, b in ipairs(bases) do
          local i2, v2, m2 = optimiseRare(slot, budget, b)
          if i2 and (not v or v2 > v) then it, v, mods, base = i2, v2, m2, findBase(b) end
        end
        if it and round == 1 and not ARMOUR_SLOT[slot] then
          local b2, v2 = tryBases(slot, budget, base, mods, v)
          if b2 ~= base then base, v = b2, v2; it = rareItem(base, mods, budget, slot) end
        end
        if it and (not had or v > cur + 1e-6) then
          if had then
            spent = spent - (prices[had] or 0); uniques[slot] = nil
            log[#log + 1] = string.format("r%d %s: raro mejor que %s", round, slot, had)
          end
          equip(slot, it)
          baseNames[slot], rareBase[slot] = base.name, base.name
          if slot == "Body Armour" then defType = base.subType end
        end
      end
    end
    -- 1b) Mano secundaria (en la primera vuelta; en la segunda se re-optimizan sus mods)
    if round == 1 and baseNames["Weapon 1"] and not locked["Weapon 2"]
       and (not baseNames["Weapon 2"] or S.needsShield(data.gems[job.gemId].grantedEffect)
         or S.needsDual(data.gems[job.gemId].grantedEffect)) then
      local mb = findBase(baseNames["Weapon 1"])
      resetCalc()
      local bestV, bestB, bestIt, bestGB = S.objective(calcBase)
      local function try(gb)
        for _, bn in ipairs(offhandBases(mb)) do
          local it, v = optimiseRare("Weapon 2", budget, bn)
          if it and v and v > bestV + 0.01 then bestV, bestB, bestIt, bestGB = v, bn, it, gb end
        end
      end
      try(false)
      local gbNode = canGiantsBlood(mb) and nodeByName("Giant's Blood")
      if gbNode and not gbNode.alloc then
        local undo = tempAlloc(gbNode)
        resetCalc()
        try(true)
        undo()
        resetCalc()
      end
      if bestB then
        if bestGB then
          local gb = nodeByName("Giant's Blood")
          local jw = keystoneJewel("Giant's Blood", #(gb.path or {}), budget, prices)
          if jw then
            forcedNodes[jw.id] = true
            spent = spent + jw.price
            uniques["Joya: Flesh Crucible"] = "Flesh Crucible"
          else
            build.spec:AllocNode(gb)
            forcedNodes[gb.id] = true
          end
          S.fullRecalc()
        end
        baseNames["Weapon 2"], rareBase["Weapon 2"] = bestB, bestB
        equip("Weapon 2", bestIt)
        log[#log + 1] = "mano secundaria: " .. bestB .. (bestGB and " (con Giant's Blood)" or "")
      end
      resetCalc()
    end
    mark("raros")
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
          local v
          it, v = bestVariantItem(slot, it, evalItem(slot, it))
          if v > cur + worthIt(cost) and (not bestV or v > bestV) then bestIt, bestV, bestP = it, v, cost end
        end
      end
      if bestIt then
        spent = spent - freed + bestP
        equip(slot, S.makeItem(bestIt.raw))
        if (build.itemsTab.slots[slot].selItemId or 0) == 0 then
          spent = spent - bestP; uniques[slot] = nil   -- PoB no lo deja ahí (p. ej. sin hueco de charm)
        else
          uniques[slot] = bestIt.title
          if slot == "Weapon 1" or slot == "Weapon 2" then baseNames[slot] = bestIt.baseName end
          log[#log + 1] = string.format("r%d %s: %s (+%.3f)", round, slot, bestIt.title, bestV - cur)
        end
      end
      end
    end
    mark("únicos")
    if round < rounds then runeSpent = chooseRunes(budget, job.runePrices or {}, log, gr and gr.slot) end
    -- 3) Soportes (con linaje), 4) árbol desde cero con el equipo nuevo, 5) ascensión
    S.fullRecalc()
    -- Con equipo de verdad puede ganar otra parte de la habilidad que con el arma blanca del cribado.
    if job.variant then job.variant = S.bestVariant() or job.variant; resetCalc() end
    mark("runas")
    local _, _, supPool = S.chooseSupports()
    mark("soportes")
    SPIRIT_SLACK = round < math.min(rounds, 3) and 60 or 0
    spiritPicked = chooseSpirit(8, budget)
    SPIRIT_SLACK = 0
    S.fullRecalc()
    mark("espíritu")
    -- El árbol del cribado ya es greedy para esta habilidad: se rehace desde cero solo en la
    -- última vuelta (con el equipo definitivo) o si el trabajo no trae árbol (maldiciones).
    if round >= math.min(2, rounds) or noTree and round == 1 then
    local proto = round >= math.min(2, rounds) and NO_JEWELS ~= true and bestRareJewel(budget)
    -- De cero solo si no hay árbol o si con el nodo forzado sobran puntos; si no, se poda el que hay (sale mejor).
    local scratch = noTree and round == 1
      or build.spec:CountAllocNodes() > S.LEVEL - 1 + build.acts[build.maxActs].questPoints
    if scratch then
    for id, node in pairs(build.spec.allocNodes) do
      if node ~= build.spec.nodes[build.spec.curClass.startNodeId] and not node.isAscendancyStart
         and not node.ascendancyName then   -- la ascensión se queda puesta para que el árbol la aproveche
        node.alloc = false; build.spec.allocNodes[id] = nil
      end
    end
    build.spec:BuildAllDependsAndPaths()
    for id in pairs(forcedNodes) do
      local n = build.spec.nodes[id]
      if n and not n.alloc then build.spec:AllocNode(n) end
    end
    -- Los nodos de atributo del árbol dan el atributo que más falte para llevar el equipo y las gemas.
    S.fullRecalc()
    do
      local o, worst = build.calcsTab.mainOutput, 0
      for i, a in ipairs({ "Str", "Dex", "Int" }) do
        local lack = (o["Req" .. a] or 0) - (o[a] or 0)
        if lack > worst then worst = lack; build.spec.attributeIndex = i end
      end
    end
    end
    mark("joya rara")
    spent = recount(uniques, prices)
    local held = heldJewels()
    if proto then seedJewels(budget, prices, spent, proto); fillSockets(proto, budget); S.CAND.sockets = true end
    mark("joyas")
    if scratch then S.HOOK.attrSlack = 0; S.greedyTree(); S.HOOK.attrSlack = nil; mark("árbol cero") end
    S.refineTree(forcedNodes, round == rounds and { 30, 20, 12 } or { 30, 15 })
    if os.getenv("DBG") then
      local c, o = S.freshCalc()
      local b0 = S.objective(o)
      for _, n in ipairs(socketNodes()) do
        local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId or 0]
        if n.path and (n.alloc or #n.path < 9) then
          io.stderr:write("SOCK ", n.id, " ", tostring(n.alloc), " ", #n.path, " ", it and it.title or "vacio", " ",
            n.alloc and 0 or S.objective(c({ addNodes = { [n] = true } }, true, S.TREE_FAST)) - b0, " cand ", tostring(S.CAND.sockets), " ", tostring(n.containJewelSocket), " ", tostring(n.isMultipleChoiceOption), " ", tostring(proto and proto.base and proto.base.name), "\n")
        end
      end
    end
    S.CAND.sockets = false
    mark("árbol")
    if proto then
      local cost, got = countSeeded(prices, held)
      spent = spent + cost
      for _, t in ipairs(got) do uniques["Joya: " .. t] = t; log[#log + 1] = "joya única (con el árbol): " .. t end
      spent, got = chooseUniqueJewels(budget, prices, spent, log)
      for _, t in ipairs(got) do uniques["Joya: " .. t] = t end
    end
    mark("joyas únicas")
    -- La ascensión se vuelve a elegir con el árbol nuevo (salvo el nodo que da la habilidad y los forzados)
    if not job.grantedBy then
      for id, node in pairs(build.spec.allocNodes) do
        if node.ascendancyName and not node.isAscendancyStart then node.alloc = false; build.spec.allocNodes[id] = nil end
      end
      build.spec:BuildAllDependsAndPaths()
      for id in pairs(forcedNodes) do
        local n = build.spec.nodes[id]
        if n and not n.alloc then build.spec:AllocNode(n) end
      end
    end
    if os.getenv("DBG") then for id in pairs(forcedNodes) do io.stderr:write("FORZADO ", id, " ", tostring(build.spec.nodes[id].alloc), "\n") end end
    mark("forzados")
    S.greedyAscendancy()
    mark("ascendencia")
    if round == rounds then
      runeSpent = chooseRunes(budget, job.runePrices or {}, log, gr and gr.slot)
      if rounds > 1 and not (gr and gr.slot == "Amulet") then anoint = chooseAnoint(log) end
      runeSpent = runeSpent + chooseCorruptions(budget, spent + runeSpent, log)
    end
    mark("runas/corr")
    S.chooseSupports(supPool)
    if round == rounds then spiritPicked = chooseSpirit(8, budget) end
    end
  end
  -- Las joyas únicas que de verdad quedan puestas (el árbol final puede haber soltado alguna de vueltas anteriores).
  spent = recount(uniques, prices)
  -- Legalidad: nada de Espíritu negativo ni únicos que en realidad no están puestos.
  S.fullRecalc()
  while (build.calcsTab.mainOutput.SpiritUnreserved or 0) < 0 and #spiritGroups > 0 do
    removeGroup(table.remove(spiritGroups, #spiritGroups)); table.remove(spiritPicked, #spiritGroups + 1)
    S.fullRecalc()
  end
  local illegal
  for slot, title in pairs(uniques) do
    if not slot:match("^Joya") then
      local _, it = currentBase(slot)
      if not it or it.title ~= title then
        spent = spent - (prices[title] or 0)
        uniques[slot] = nil
        if locked[slot] then illegal = "no se puede llevar " .. title end
      end
    end
  end
  local mg = S.mainGroup().gemList[1]
  if not mg or (mg.gemId ~= job.gemId and mg.nameSpec ~= job.gem) then illegal = "se perdió la habilidad principal" end
  if (build.calcsTab.mainOutput.SpiritUnreserved or 0) < 0 then illegal = "Espíritu insuficiente" end
  if build.spec:CountAllocNodes() > S.LEVEL - 1 + build.acts[build.maxActs].questPoints then illegal = "puntos de árbol de más" end
  -- Final: cálculo completo con EHP
  S.HOOK.full = true
  local st = S.finalStats()
  local out = build.calcsTab.mainOutput
  local r = {
    key = job.key, ascendancy = job.ascendancy, class = job.class, gem = job.gem, gemId = job.gemId, budget = budget,
    DPS = (function() updateExclude(); return S.dpsOf(out) end)(), FullDPS = out.FullDPS,
    excluded = (function() local l = {} for k in pairs(S.HOOK.exclude or {}) do l[#l + 1] = k end return l end)(), CombinedDPS = S.mainDps(out), TotalEHP = out.TotalEHP,
    Life = out.Life, EnergyShield = out.EnergyShield, Armour = out.Armour, Evasion = out.Evasion,
    Speed = out.Speed, AreaOfEffectRadius = out.AreaOfEffectRadius, ProjectileCount = out.ProjectileCount,
    PierceCount = out.PierceCount, ChainMax = out.ChainMax, CritChance = out.CritChance,
    Str = out.Str, Dex = out.Dex, Int = out.Int, req = { Str = out.ReqStr, Dex = out.ReqDex, Int = out.ReqInt }, reqOK = attrPenalty(out) == 0,
    FireResist = out.FireResist, ColdResist = out.ColdResist, LightningResist = out.LightningResist,
    ChaosResist = out.ChaosResist, resOK = resPenalty(out) == 0,
    PhysMaxHit = st.PhysMaxHit, FireMaxHit = st.FireMaxHit, ColdMaxHit = st.ColdMaxHit,
    LightningMaxHit = st.LightningMaxHit, ChaosMaxHit = st.ChaosMaxHit, EvadeChance = st.EvadeChance,
    BlockChance = st.BlockChance, worstHit = worstHit(out), targets = targetsOf(out), mode = MODE,
    costOK = costPenalty(out) == 0, manaSecs = manaSecs(out), sustain = { out.ManaCost, out.LifeCost, out.Speed, out.ManaRegenRecovery, out.ManaLeechGainRate, out.LifeRegenRecovery, out.LifeLeechGainRate, out.ManaPerSecondCost, out.LifePerSecondCost }, ManaCost = out.ManaCost, LifeCost = out.LifeCost, ManaUnreserved = out.ManaUnreserved,
    variant = job.variant, detail = S.realismDetail(job.gemId, out), illegal = illegal, anoint = anoint, runePrice = runeSpent,
    uniquesPrice = spent, rarePrice = 0, uniques = uniques, supports = S.names((function()
      local l = {}
      for i = 2, #S.mainGroup().gemList do l[#l + 1] = S.mainGroup().gemList[i].gemData end
      return l
    end)()), tree = S.allocatedIds(false), nodeAttr = S.nodeAttrs(), ascNodes = S.allocatedIds(true), items = snapshotItems(),
    seconds = os.clock() - t0, log = log, spirit = spiritPicked, offhand = baseNames["Weapon 2"],
    config = (function()
      local c = {}
      for _, k in ipairs(CHARGES) do c[k] = build.configTab.input[k] == true end
      return c
    end)(),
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
  r.price = r.uniquesPrice + r.rarePrice + r.lineagePrice + r.runePrice
  r.unpriced = {}
  for _, t in pairs(uniques) do if not prices[t] then r.unpriced[#r.unpriced + 1] = t end end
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
  return { S = S, optimiseRare = optimiseRare, chooseSpirit = chooseSpirit, evalItem = evalItem, resetCalc = resetCalc, worstHit = worstHit, SLOTS = SLOTS, ITEM_FAST = ITEM_FAST, equip = equip, canGiantsBlood = canGiantsBlood, uniquesFor = uniquesFor, findBase = findBase,
           resPenalty = resPenalty, attrPenalty = attrPenalty, refreshRequirements = function() end, worstHit = worstHit, targetsOf = targetsOf,
           snapshotItems = snapshotItems, EXTRA_SLOTS = EXTRA_SLOTS, updateExclude = updateExclude, socketNodes = socketNodes,
           uniqueJewelList = uniqueJewelList, uniqueOK = uniqueOK, CAP = CAP, restoreSpirit = function(list)
             for _, entry in ipairs(list or {}) do
               local gems, levels = {}, {}
               local tree = tostring(entry):sub(1, 1) == "@"
               entry = tostring(entry):gsub("^@", "")
               for nm in tostring(entry):gmatch("[^+]+") do
                 local lv = nm:match("%(nv%. (%d+)%)")
                 nm = nm:gsub("%s*%(nv%. %d+%)", "")
                 if lv then levels[#gems + 1] = tonumber(lv) end
                 local g = S.gemByName((nm:gsub("^%s+", ""):gsub("%s+$", "")))
                 if g then gems[#gems + 1] = g end
               end
               if tree then
                 for _, g in ipairs(treeGroups()) do
                   if gems[1] and g.gemList[1].nameSpec == gems[1].name then
                     for i = 2, #gems do g.gemList[i] = S.gemEntry(gems[i]) end
                     build.skillsTab:ProcessSocketGroup(g)
                   end
                 end
               elseif #gems > 0 then addGroup(gems, #levels == #gems and levels or nil) end
             end
             setWarcry()
           end }
end
for line in io.lines(ARGS[1]) do
  if line:match("%S") then
    local job = dkjson.decode(line)
    CURJOB = job
    local ok, res = pcall(runJob, job)
    if not ok then res = { key = job.key, gem = job.gem, ascendancy = job.ascendancy, budget = job.budget, error = tostring(res) } end
    io.stdout:write("@@P2@@", dkjson.encode(res), "\n")
    io.stdout:flush()
  end
end
