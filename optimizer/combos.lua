-- Fase 4 (combos): busca combinaciones de 1, 2 y 3 piezas que hagan viable una build.
-- Piezas: cada único de cada ranura (incluidas joyas únicas en un hueco del árbol), cada keystone
-- y cada notable de ascensión que la build no tenga.
--   1) Todas las piezas sueltas: f(pieza) sobre la build terminada de la fase 2.
--   2) Pares entre las piezas candidatas C = las 4 mejores de cada ranura/tipo + las 5 mejores piezas
--      «con mecánica» de cada ranura/tipo (el propio PoB dice que tienen condiciones, conversiones,
--      flags, habilidades o cambios de reglas; las de estadísticas planas no crean combos que no se
--      vean ya en el top de su ranura) que solas no hunden la build (f > f0 − 0,3).
--      Cada pieza de un combo tiene que aportar (> 0,005): sin «pasajeros».
--   3) Tríos: los 15 mejores pares (por ganancia y por «extra» sobre su mejor pieza) + cada pieza de C.
-- Sin tope de precio: el precio del combo se apunta y la fase de reconstrucción lo asigna a su
-- presupuesto (0–10, 10–50, 50+ div). Los nodos se suman sin pagar camino (mide el efecto).
-- f = ln DPS + 0,5·ln(Vida+EE) − penalizaciones (sin EHP completo: va en la reconstrucción).
--
-- Uso (desde vendor/PathOfBuilding-PoE2/src): luajit ../../../optimizer/combos.lua bases.jsonl
-- Salida: una línea "@@P4@@{json}" por build.

local ARGS = { unpack(arg) }
PHASE2_LIB = true
local P = dofile("../../../optimizer/phase2.lua")
local S = P.S
local dkjson = require("dkjson")
local TOPSLOT = tonumber(os.getenv("P4_TOPSLOT") or "4")
local SPECIAL = tonumber(os.getenv("P4_SPECIAL") or "5")   -- piezas «con mecánica» por ranura/tipo (las mejores)
local TOPPAIRS = tonumber(os.getenv("P4_TOPPAIRS") or "15")
local KEEP = tonumber(os.getenv("P4_KEEP") or "30")
local MINF = -0.3      -- las piezas «con mecánica» entran en los pares si solas no hunden la build
local MINC = 0.005     -- cada pieza de un combo tiene que aportar al menos esto
-- Aceleración: con nodos añadidos NO se puede reutilizar la asignación de nodos (nodeAlloc), y al
-- cambiar objetos no se reutilizan los requisitos de objetos (ver phase2.lua, ITEM_FAST).
local MIXED = { requirementsGems = true }
local function accel(ov) return ov.addNodes and MIXED or P.ITEM_FAST end

-- ¿Tiene el objeto alguna mecánica (no solo estadísticas planas)?
local function special(it)
  for _, m in ipairs(it.modList or {}) do
    if m.type == "FLAG" or m.type == "OVERRIDE" or m.type == "LIST" or m[1] ~= nil
       or (m.flags or 0) ~= 0 or (m.keywordFlags or 0) ~= 0
       or tostring(m.name):match("Convert") or tostring(m.name):match("GainAs") or tostring(m.name):match("Skill")
       or tostring(m.name):match("Trigger") then
      return true
    end
  end
  return false
end

local function runBase(b)
  local t0 = os.clock()
  local wb = b.items and b.items["Weapon 1"] and b.items["Weapon 1"].base
  local ob = b.items and b.items["Weapon 2"] and b.items["Weapon 2"].base
  b.weapon = wb or "ninguna"
  S.rebuildRow(b)
  S.mainGroup().includeInFullDPS = true
  for slot, it in pairs(b.items or {}) do
    if it.raw and build.itemsTab.slots[slot] then P.equip(slot, S.makeItem(it.raw)) end
  end
  P.restoreSpirit(b.spirit)
  local spec = build.spec
  -- Hueco para probar joyas únicas: uno asignado sin joya única, o el más cercano.
  local jslot
  for _, n in ipairs(P.socketNodes()) do
    if n.alloc then
      local it = build.itemsTab.items[build.itemsTab.slots["Jewel " .. n.id].selItemId]
      if not (it and it.rarity == "UNIQUE") then jslot = "Jewel " .. n.id break end
    end
  end
  if not jslot then
    local best
    for _, n in ipairs(P.socketNodes()) do
      if not n.alloc and n.path and #n.path > 0 and (not best or #n.path < #best.path) then best = n end
    end
    if best then spec:AllocNode(best); jslot = "Jewel " .. best.id end
  end
  S.fullRecalc()
  P.refreshRequirements()

  -- Piezas
  local pieces = {}
  local function addU(slot, it, group)
    pieces[#pieces + 1] = { kind = "U", slot = slot, item = it, name = it.title, group = group, special = special(it) }
  end
  -- ranuras fijas: la del único que da la habilidad y las de objetos forzados
  local fixed = {}
  local gr = S.grantFor(data.gems[b.gemId])
  if gr then fixed[gr.slot] = true end
  for _, f in ipairs((b.forced or {}).items or {}) do fixed[f.slot] = true end
  for _, slot in ipairs(P.SLOTS) do
    if slot ~= "Ring 2" and not fixed[slot] then
      local base = slot == "Weapon 1" and wb or slot == "Weapon 2" and ob or nil
      if slot ~= "Weapon 1" or base then
        for _, it in ipairs(P.uniquesFor(slot, base)) do addU(slot, it, slot) end
      end
    end
  end
  -- Segunda arma o escudo con un arma a dos manos: solo valen junto con Giant's Blood (combo de dos piezas).
  local gbNode
  for _, n in pairs(spec.nodes) do if n.dn == "Giant's Blood" and not n.ascendancyName then gbNode = n end end
  if wb and gbNode and not gbNode.alloc and P.canGiantsBlood(P.findBase(wb) or {}) and not fixed["Weapon 2"] then
    for _, it in ipairs(P.uniquesFor("Weapon 2", nil, { giantsBlood = true })) do
      addU("Weapon 2", it, "Weapon 2"); pieces[#pieces].needsGB = true
    end
  end
  if jslot then for _, it in ipairs(P.uniqueJewelList()) do addU(jslot, it, "Jewel") end end
  for id, n in pairs(spec.nodes) do
    if not n.alloc then
      if n.type == "Keystone" and not n.ascendancyName then
        pieces[#pieces + 1] = { kind = "K", node = n, name = n.dn, group = "Keystone", special = true }
      elseif n.type == "Notable" and n.ascendancyName == spec.curAscendClassName then
        pieces[#pieces + 1] = { kind = "N", node = n, name = n.dn, group = "Ascensión", special = true }
      end
    end
  end
  table.sort(pieces, function(a, c) return a.group .. a.name < c.group .. c.name end)

  -- Evaluación de un conjunto de piezas: la primera pieza-objeto va por repSlot, el resto se equipa
  -- de verdad y se deshace; los nodos van en addNodes.
  local function slotOf(p, taken)
    if p.kind ~= "U" then return nil end
    if p.slot == "Ring 1" and taken["Ring 1"] then return "Ring 2" end
    return p.slot
  end
  local function evalSet(set)
    local taken, items, nodes = {}, {}, nil
    for _, p in ipairs(set) do
      if p.kind == "U" then
        local sl = slotOf(p, taken)
        if taken[sl] then return nil end
        taken[sl] = true
        items[#items + 1] = { slot = sl, item = p.item }
      else
        nodes = nodes or {}
        nodes[p.node] = true
      end
    end
    local saved = {}
    for i = 2, #items do
      local s = build.itemsTab.slots[items[i].slot]
      saved[#saved + 1] = { slot = items[i].slot, id = s.selItemId }
      P.equip(items[i].slot, S.makeItem(items[i].item.raw))
    end
    if #items > 1 then P.refreshRequirements() end
    local calc = S.freshCalc()
    local ov = { addNodes = nodes }
    if items[1] then ov.repSlotName, ov.repItem = items[1].slot, items[1].item end
    local ok, out = pcall(calc, ov, true, accel(ov))
    for _, sv in ipairs(saved) do build.itemsTab.slots[sv.slot]:SetSelItemId(sv.id) end
    if #saved > 0 then build.itemsTab:PopulateSlots(); S.fullRecalc(); P.refreshRequirements() end
    if not ok then return nil end
    return S.objective(out), S.dpsOf(out), (out.Life or 0) + (out.EnergyShield or 0)
  end

  -- 1) Sueltas (rápido: una sola calculadora)
  local calc0, out0 = S.freshCalc()
  local f0, d0, h0 = S.objective(out0), S.dpsOf(out0), P.worstHit(out0)
  for _, p in ipairs(pieces) do
    local ov = {}
    if p.needsGB then ov.addNodes = { [gbNode] = true } end
    if p.kind == "U" then ov.repSlotName, ov.repItem = p.slot, p.item else ov.addNodes = { [p.node] = true } end
    local ok, out = pcall(calc0, ov, true, accel(ov))
    if ok then p.f, p.dps, p.pool = S.objective(out), S.dpsOf(out), P.worstHit(out) end
  end
  local function tlog(msg) if os.getenv("P4_TIME") then io.stderr:write(string.format("T %.1f %s\n", os.clock() - t0, msg)) end end
  tlog("sueltas " .. #pieces)
  -- Candidatas
  local byGroup = {}
  for _, p in ipairs(pieces) do
    if p.f then byGroup[p.group] = byGroup[p.group] or {}; table.insert(byGroup[p.group], p) end
  end
  local C, inC = {}, {}
  for g, l in pairs(byGroup) do
    table.sort(l, function(a, c) return a.f > c.f end)
    local nSpecial = 0
    for i, p in ipairs(l) do
      local take = i <= TOPSLOT
      if not take and p.special and p.f - f0 > MINF and nSpecial < SPECIAL then
        take, nSpecial = true, nSpecial + 1
      end
      if take and not inC[p] then inC[p] = true; C[#C + 1] = p end
    end
  end
  table.sort(C, function(a, c) return a.group .. a.name < c.group .. c.name end)

  tlog("candidatas " .. #C)
  local combos = {}
  local function record(set, f, dps, pool)
    local names, best = {}, nil
    for _, p in ipairs(set) do
      names[#names + 1] = p.name
      best = math.max(best or -1e9, p.f or -1e9)
    end
    combos[#combos + 1] = { pieces = names, n = #set, gain = f - f0, extra = f - math.max(best, f0),
                            dpsRatio = d0 > 0 and dps / d0 or nil, poolRatio = h0 > 0 and pool / h0 or nil, set = set }
  end
  for _, p in ipairs(pieces) do
    if p.f and not p.needsGB then record({ p }, p.f, p.dps, p.pool) end
  end
  -- 2) Pares: agrupando por la primera pieza (se equipa una vez)
  local nEval = #pieces
  local function compatible(a, c)
    if a == c then return false end
    if (a.needsGB and c.node ~= gbNode) or (c.needsGB and a.node ~= gbNode) then return false end
    if a.kind == "U" and c.kind == "U" then
      if a.group == c.group and a.slot ~= "Ring 1" then return false end
      if a.name == c.name then return false end
    end
    return true
  end
  local pairList = {}
  for i = 1, #C do
    local a = C[i]
    -- equipa a «a» de verdad si es objeto, y prueba cada «c» por repSlot/addNodes
    local saved
    if a.kind == "U" then
      local s = build.itemsTab.slots[a.slot]
      saved = s.selItemId
      P.equip(a.slot, S.makeItem(a.item.raw)); S.fullRecalc(); P.refreshRequirements()
    end
    local calcA = S.freshCalc()
    for j = i + 1, #C do
      local c = C[j]
      if compatible(a, c) then
        local ov = {}
        if a.kind ~= "U" then ov.addNodes = { [a.node] = true } end
        if c.kind == "U" then
          ov.repSlotName = (c.slot == "Ring 1" and a.slot == "Ring 1") and "Ring 2" or c.slot
          ov.repItem = c.item
        else
          ov.addNodes = ov.addNodes or {}
          ov.addNodes[c.node] = true
        end
        local ok, out = pcall(calcA, ov, true, accel(ov))
        nEval = nEval + 1
        if ok then
          local f = S.objective(out)
          -- las dos piezas tienen que aportar (si no, es una pieza suelta con un «pasajero»)
          if f - (a.f or -1e9) > MINC and (c.needsGB and f > f0 + MINC or f - (c.f or -1e9) > MINC) then
            record({ a, c }, f, S.dpsOf(out), P.worstHit(out))
            pairList[#pairList + 1] = combos[#combos]
          end
        end
      end
    end
    if saved then
      build.itemsTab.slots[a.slot]:SetSelItemId(saved); build.itemsTab:PopulateSlots(); S.fullRecalc(); P.refreshRequirements()
    end
  end
  tlog("pares " .. nEval)
  -- 3) Tríos a partir de los mejores pares (por ganancia y por extra)
  local seeds, seen = {}, {}
  for _, key in ipairs({ "gain", "extra" }) do
    table.sort(pairList, function(a, c) return a[key] > c[key] end)
    for i = 1, math.min(TOPPAIRS, #pairList) do
      local pr = pairList[i]
      local k = pr.pieces[1] .. "+" .. pr.pieces[2]
      if not seen[k] and pr.gain > 0 then seen[k] = true; seeds[#seeds + 1] = pr end
    end
  end
  -- Cada par semilla se monta de verdad una vez (objetos equipados, nodos en addNodes) y la tercera
  -- pieza se prueba con repSlot/addNodes, igual que en los pares.
  local seenT = {}
  for _, pr in ipairs(seeds) do
    local saved, used, seedNodes = {}, {}, {}
    for _, p in ipairs(pr.set) do
      if p.kind == "U" then
        local sl = (p.slot == "Ring 1" and used["Ring 1"]) and "Ring 2" or p.slot
        used[sl] = true
        saved[#saved + 1] = { slot = sl, id = build.itemsTab.slots[sl].selItemId }
        if p.needsGB then   -- PoB no la dejaría puesta sin el nodo asignado: se pone sin validar
          local it = S.makeItem(p.item.raw)
          build.itemsTab:AddItem(it, true); build.itemsTab.slots[sl]:SetSelItemId(it.id)
        else
          P.equip(sl, S.makeItem(p.item.raw))
        end
      else
        seedNodes[p.node] = true
      end
    end
    if #saved > 0 then S.fullRecalc(); P.refreshRequirements() end
    local calcS = S.freshCalc()
    for _, c in ipairs(C) do
      local gbSeed = pr.set[2].needsGB   -- par {Giant's Blood, segunda arma}: la tercera pieza es libre
      local slotC = c.kind == "U" and c.slot or nil
      local okC = compatible(pr.set[1], c) and (compatible(pr.set[2], c) or (gbSeed and c ~= pr.set[2] and slotC ~= "Weapon 2" and not c.needsGB))
      if okC then
        local names = { pr.pieces[1], pr.pieces[2], c.name }
        table.sort(names)
        local k = table.concat(names, "+")
        local ov = { addNodes = next(seedNodes) and {} or nil }
        for n in pairs(seedNodes) do ov.addNodes[n] = true end
        local okSlot = true
        if c.kind == "U" then
          local sl = c.slot
          if sl == "Ring 1" and used["Ring 1"] then sl = "Ring 2" end
          if used[sl] then okSlot = false end
          ov.repSlotName, ov.repItem = sl, c.item
        else
          ov.addNodes = ov.addNodes or {}
          ov.addNodes[c.node] = true
        end
        if okSlot and not seenT[k] then
          seenT[k] = true
          local ok, out = pcall(calcS, ov, true, accel(ov))
          nEval = nEval + 1
          if ok then
            local f = S.objective(out)
            if f - (pr.gain + f0) > MINC and f - (c.f or -1e9) > MINC then
              record({ pr.set[1], pr.set[2], c }, f, S.dpsOf(out), P.worstHit(out))
              combos[#combos].extra = f - math.max(pr.gain + f0, c.f or -1e9, f0)
            end
          end
        end
      end
    end
    if #saved > 0 then
      for _, sv in ipairs(saved) do build.itemsTab.slots[sv.slot]:SetSelItemId(sv.id) end
      build.itemsTab:PopulateSlots(); S.fullRecalc(); P.refreshRequirements()
    end
  end
  tlog("tríos " .. nEval)
  -- Resumen: los mejores por ganancia (DPS+vida), por DPS y por vida, y los de más «extra».
  local function top(key, n, filter)
    local l = {}
    for _, c in ipairs(combos) do if not filter or filter(c) then l[#l + 1] = c end end
    table.sort(l, function(a, c) return (a[key] or -1e9) > (c[key] or -1e9) end)
    local out = {}
    for i = 1, math.min(n, #l) do
      local c = l[i]
      local items, nodes = {}, {}
      for _, p in ipairs(c.set) do
        if p.kind == "U" then items[#items + 1] = { slot = p.group == "Jewel" and "Jewel" or p.slot, name = p.name }
        else nodes[#nodes + 1] = p.name end
      end
      out[i] = { pieces = c.pieces, n = c.n, gain = c.gain, extra = c.extra, dpsRatio = c.dpsRatio,
                 poolRatio = c.poolRatio, items = items, nodes = nodes }
    end
    return out
  end
  return {
    key = b.key, ascendancy = b.ascendancy, class = b.class, gem = b.gem, budget = b.budget, baseDPS = d0, baseObj = f0,
    basePool = h0, targets = P.targetsOf(out0), nPieces = #pieces, nCand = #C, nEval = nEval,
    topGain = top("gain", KEEP), topDPS = top("dpsRatio", KEEP, function(c) return (c.poolRatio or 0) > 0.7 end),
    topPool = top("poolRatio", 10, function(c) return (c.dpsRatio or 0) > 0.7 end),
    topExtra = top("extra", KEEP, function(c) return c.n > 1 and c.gain > 0.01 end),
    seconds = os.clock() - t0,
  }
end

for line in io.lines(ARGS[1]) do
  if line:match("%S") then
    local b = dkjson.decode(line)
    local ok, res = pcall(runBase, b)
    if not ok then res = { key = b.key, ascendancy = b.ascendancy, gem = b.gem, budget = b.budget, error = tostring(res) } end
    io.stdout:write("@@P4@@", dkjson.encode(res), "\n")
    io.stdout:flush()
  end
end
