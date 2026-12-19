-- Fase 3 (caza de sinergias por pares) sobre builds terminadas de la fase 2.
-- Para cada build base mide f(base), f(A), f(B) y f(A+B) con A, B entre:
--   U = cada único de cada ranura (sustituye la pieza actual), K = cada keystone,
--   N = cada notable de ascensión de su ascensión que no tenga, L = cada soporte de linaje
--   (sustituye al soporte que menos aporta).
-- Pares: U×K, U×N, K×N y, para cada L, L×U y L×K.
-- Interacción = f(A+B) − f(A) − f(B) + f(base)  (f = ln DPS + 0,5·ln(Vida+EE) − penalizaciones).
-- Una interacción alta y positiva = combo oculto (cada pieza sola rinde menos que juntas).
-- Simplificación: los keystones y notables se suman sin pagar el camino ni respetar el límite de
-- 8 puntos de ascensión: mide el valor del efecto, no si cabe en la build.
--
-- Uso (desde vendor/PathOfBuilding-PoE2/src): luajit ../../../optimizer/phase3.lua bases.jsonl
-- Salida: una línea "@@P3@@{json}" por base.

local ARGS = { unpack(arg) }
PHASE2_LIB = true
local P = dofile("../../../optimizer/phase2.lua")
local S = P.S
local dkjson = require("dkjson")
local KEEP = tonumber(os.getenv("P3_KEEP") or "40")

local function topN(list, n, key)
  table.sort(list, function(a, b) return a[key] > b[key] end)
  local out = {}
  for i = 1, math.min(n, #list) do out[i] = list[i] end
  return out
end

local function runBase(b)
  local t0 = os.clock()
  local wb = b.items and b.items["Weapon 1"] and b.items["Weapon 1"].base
  b.weapon = wb or "ninguna"
  S.rebuildRow(b)
  S.mainGroup().includeInFullDPS = true
  for slot, it in pairs(b.items or {}) do
    if it.raw then P.equip(slot, S.makeItem(it.raw)) end
  end
  S.fullRecalc()
  P.refreshRequirements()
  local spec = build.spec
  -- Candidatos
  local U = {}
  for _, slot in ipairs(P.SLOTS) do
    if slot ~= "Ring 2" then
      local base = wb
      for _, it in ipairs(P.uniquesFor(slot, base)) do
        U[#U + 1] = { slot = slot, item = it, name = it.title }
      end
    end
  end
  local K, N = {}, {}
  for id, n in pairs(spec.nodes) do
    if not n.alloc then
      if n.type == "Keystone" and not n.ascendancyName then K[#K + 1] = n
      elseif n.type == "Notable" and n.ascendancyName == spec.curAscendClassName then N[#N + 1] = n end
    end
  end
  table.sort(K, function(a, b) return a.id < b.id end)
  table.sort(N, function(a, b) return a.id < b.id end)
  local L = {}
  for _, g in ipairs(S.allSupports()) do
    if g.tags and g.tags.lineage then L[#L + 1] = g end
  end

  local function evalWith(calc, u, nodes)
    local ov = {}
    if u then ov.repSlotName, ov.repItem = u.slot, u.item end
    if nodes then ov.addNodes = nodes end
    local ok, out = pcall(calc, ov, true, P.ITEM_FAST)
    if not ok then return nil end
    return S.objective(out), S.dpsOf(out)
  end

  local pairsOut, singles = {}, {}
  local function scan(calc, f0, prefix, withPairs)
    local fu, fk, fn = {}, {}, {}
    for i, u in ipairs(U) do fu[i] = evalWith(calc, u) end
    for i, k in ipairs(K) do fk[i] = evalWith(calc, nil, { [k] = true }) end
    for i, n in ipairs(N) do fn[i] = evalWith(calc, nil, { [n] = true }) end
    local function add(a, fa, bname, fb, fab, kind)
      if fa and fb and fab then
        pairsOut[#pairsOut + 1] = { a = a, b = bname, kind = kind, inter = fab - fa - fb + f0, gain = fab - f0,
                                    ga = fa - f0, gb = fb - f0 }
      end
    end
    for i, u in ipairs(U) do
      if fu[i] then singles[#singles + 1] = { what = prefix .. u.name, slot = u.slot, gain = fu[i] - f0 } end
    end
    for i, k in ipairs(K) do if fk[i] then singles[#singles + 1] = { what = prefix .. k.dn, gain = fk[i] - f0 } end end
    for i, n in ipairs(N) do if fn[i] then singles[#singles + 1] = { what = prefix .. n.dn, gain = fn[i] - f0 } end end
    if not withPairs then return end
    for i, u in ipairs(U) do
      if fu[i] then
        for j, k in ipairs(K) do add(u.name, fu[i], k.dn, fk[j], (evalWith(calc, u, { [k] = true })), "único × keystone") end
        for j, n in ipairs(N) do add(u.name, fu[i], n.dn, fn[j], (evalWith(calc, u, { [n] = true })), "único × ascensión") end
      end
    end
    for i, k in ipairs(K) do
      for j, n in ipairs(N) do add(k.dn, fk[i], n.dn, fn[j], (evalWith(calc, nil, { [k] = true, [n] = true })), "keystone × ascensión") end
    end
  end

  local calc, baseOut = S.freshCalc()
  local f0 = S.objective(baseOut)
  local dps0 = S.dpsOf(baseOut)
  scan(calc, f0, "", true)
  -- Linaje: sustituye al soporte de menor aporte
  local group = S.mainGroup()
  local sup = {}
  for i = 2, #group.gemList do sup[#sup + 1] = group.gemList[i].gemData end
  local active = S.mainActiveSkill()
  if #sup > 0 and active then
    local worst, worstV
    for i = 1, #sup do
      local trial = {}
      for j, g in ipairs(sup) do if j ~= i then trial[#trial + 1] = g end end
      S.setSupports(trial); S.fullRecalc()
      local v = S.objective(build.calcsTab.mainOutput)
      if not worstV or v > worstV then worst, worstV = i, v end
    end
    local have = {}
    for _, g in ipairs(sup) do have[S.family(g)] = true end
    for _, l in ipairs(L) do
      if not have[S.family(l)] and calcLib.canGrantedEffectSupportActiveSkill(l.grantedEffect, active) then
        local trial = {}
        for j, g in ipairs(sup) do trial[#trial + 1] = (j == worst) and l or g end
        S.setSupports(trial); S.fullRecalc()
        local cl, outL = S.freshCalc()
        local fl = S.objective(outL)
        singles[#singles + 1] = { what = l.name .. " (en lugar de " .. sup[worst].name .. ")", gain = fl - f0 }
        -- pares L×U y L×K: f(L+X) con el soporte puesto
        for _, u in ipairs(U) do
          local fx = evalWith(cl, u)
          if fx then pairsOut[#pairsOut + 1] = { a = l.name, b = u.name, kind = "linaje × único", gain = fx - f0, inter = nil } end
        end
        for _, k in ipairs(K) do
          local fx = evalWith(cl, nil, { [k] = true })
          if fx then pairsOut[#pairsOut + 1] = { a = l.name, b = k.dn, kind = "linaje × keystone", gain = fx - f0, inter = nil } end
        end
      end
    end
    S.setSupports(sup); S.fullRecalc()
  end
  -- Interacción de los pares con linaje: f(L+X) − f(L) − f(X) + f0
  local fs = {}
  for _, s in ipairs(singles) do fs[s.what:gsub(" %(en lugar de .*%)$", "")] = s.gain end
  for _, p in ipairs(pairsOut) do
    if p.inter == nil then
      p.ga, p.gb = fs[p.a] or 0, fs[p.b] or 0
      p.inter = p.gain - p.ga - p.gb
    end
  end
  -- Solo interesan los pares que mejoran la build y superan a su mejor pieza suelta: «extra» es lo
  -- que añade el par sobre la mejor de las dos por separado. (Una interacción positiva entre dos
  -- piezas que hunden la build solo dice que juntas la hunden algo menos: se descarta.)
  local inter, combos = {}, {}
  for _, p in ipairs(pairsOut) do
    p.extra = p.gain - math.max(p.ga or 0, p.gb or 0, 0)
    if p.gain > 0.01 and p.extra > 0.01 then
      combos[#combos + 1] = p
      if p.inter > 0.01 then inter[#inter + 1] = p end
    end
  end
  return {
    key = b.key, ascendancy = b.ascendancy, gem = b.gem, budget = b.budget, baseDPS = dps0, baseObj = f0,
    nU = #U, nK = #K, nN = #N, nL = #L, evals = #pairsOut + #singles,
    topInteraction = topN(inter, KEEP, "inter"), topExtra = topN(combos, KEEP, "extra"),
    topGain = topN(pairsOut, KEEP, "gain"),
    topSingles = topN(singles, KEEP, "gain"), seconds = os.clock() - t0,
  }
end

for line in io.lines(ARGS[1]) do
  if line:match("%S") then
    local b = dkjson.decode(line)
    local ok, res = pcall(runBase, b)
    if not ok then res = { key = b.key, ascendancy = b.ascendancy, gem = b.gem, budget = b.budget, error = tostring(res) } end
    io.stdout:write("@@P3@@", dkjson.encode(res), "\n")
    io.stdout:flush()
  end
end
