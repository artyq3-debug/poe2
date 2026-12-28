"""Fase 2 (búsqueda profunda): equipo realista por presupuesto, únicos, soportes de linaje,
árbol y ascensión re-optimizados (optimizer/phase2.lua) sobre los candidatos del cribado.

Candidatos (≈ 250 + maldiciones):
  * por ascensión, las 5 mejores habilidades por DPS contra jefe (realista, optimizer/realistic.py)
    y las 5 con más «ventaja» de la ascensión (DPS ≥ 10.000), sin repetir;
  * cada maldición en cada ascensión (presupuestos medio y caro): sin daño propio, pero un soporte
    puede crear una habilidad que sí lo tiene (p. ej. Doedre's Undoing → Dark Consequences).
Presupuestos: barato, medio, caro. Soportes de linaje con precio de poe.ninja: hasta 1 div por gema en
«barato», 10 en «medio», sin tope en «caro» (sin precio conocido, solo en «caro»).

Uso:
    python3 -m optimizer.phase2 --list                     → cuántos trabajos hay
    python3 -m optimizer.phase2 --jobs N [--shard I/N]     → results/phase2/raw.jsonl (reanudable)
    python3 -m optimizer.phase2 --merge carpeta            → results/phase2/raw.jsonl.gz
"""
from __future__ import annotations

import argparse
import gzip
import json
import math
import os
import re
import statistics
import subprocess
import sys
import tempfile
import threading
from collections import defaultdict
from pathlib import Path

from optimizer.details import row_key
from optimizer.realistic import adjust
from optimizer.screen import LUAJIT, OUT as SCREEN_OUT, SRC, lua_env

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / os.environ.get("P2_DIR", "phase2")
PHASE2 = ROOT / "optimizer" / "phase2.lua"
BUDGETS = ("barato", "medio", "caro")
TOP_DPS, TOP_ADV = 5, 5


def _details() -> dict:
    p = SCREEN_OUT / "details.jsonl.gz"
    lines = gzip.open(p, "rt").read().splitlines() if p.exists() else (SCREEN_OUT / "details.jsonl").read_text().splitlines()
    return {row_key(d): d for d in map(json.loads, filter(str.strip, lines)) if not d.get("error")}


def candidates() -> list[dict]:
    det = _details()
    rows = [r for r in map(json.loads, gzip.open(SCREEN_OUT / "raw.jsonl.gz", "rt")) if not r.get("error") and r.get("DPS")]
    for r in rows:
        d = det.get(row_key(r))
        r["boss"] = adjust(d)["dps"] if d else r["DPS"]
    med = defaultdict(list)
    for r in rows:
        med[r["gem"]].append(r["DPS"])
    med = {g: statistics.median(v) for g, v in med.items()}
    by_asc = defaultdict(list)
    for r in rows:
        r["adv"] = r["DPS"] / med[r["gem"]] if med[r["gem"]] else 0
        by_asc[r["ascendancy"]].append(r)
    chosen = {}
    for asc, lst in by_asc.items():
        for r in sorted(lst, key=lambda r: -r["boss"])[:TOP_DPS]:
            chosen[row_key(r)] = dict(r, why="dps")
        for r in sorted([r for r in lst if r["DPS"] >= 10000], key=lambda r: -r["adv"])[:TOP_ADV]:
            chosen.setdefault(row_key(r), dict(r, why="ventaja"))
    # Parejas del top de poe.ninja que el cribado con equipo blanco deja fuera (results/compare/meta_pairs.json)
    meta = ROOT / "results" / "compare" / "meta_pairs.json"
    if meta.exists():
        for asc, gem in json.loads(meta.read_text())["pairs"]:
            cand = [r for r in by_asc.get(asc, []) if r["gem"] == gem]
            if cand:
                r = max(cand, key=lambda r: r["DPS"])
                chosen.setdefault(row_key(r), dict(r, why="poe.ninja"))
    jobs = [dict(r, budget=b) for r in chosen.values() for b in BUDGETS]
    # Maldiciones × ascensiones
    cat = json.loads((SCREEN_OUT / "catalogo.json").read_text())
    curses = [s for s in cat["skills"] if "Curse" in (s.get("tags") or "")]
    for c in cat["classes"]:
        for asc in c["ascendancies"]:
            if asc == "Abyssal Lich":
                continue
            for s in curses:
                for b in ("medio", "caro"):
                    jobs.append({"classId": c["id"], "class": c["name"], "ascendancy": asc, "gem": s["name"],
                                 "gemId": s["gemId"], "weaponType": "Staff", "supports": [], "tree": [], "ascNodes": [],
                                 "budget": b, "why": "maldición"})
    for j in jobs:
        j["key"] = f'{row_key(j)}|{j["budget"]}'
    jobs.sort(key=lambda j: j["key"])
    return jobs


def all_pairs(budgets=("medio",)) -> list[dict]:
    """Modo completo: todas las parejas (ascensión, habilidad) con daño en el cribado + maldiciones."""
    rows = [r for r in map(json.loads, gzip.open(SCREEN_OUT / "raw.jsonl.gz", "rt")) if not r.get("error") and r.get("DPS")]
    best = {}
    for r in rows:
        k = (r["ascendancy"], r["gem"])
        if k not in best or r["DPS"] > best[k]["DPS"]:
            best[k] = r
    jobs = [dict(r, budget=b, why="todas") for r in best.values() for b in budgets]
    cat = json.loads((SCREEN_OUT / "catalogo.json").read_text())
    curses = [s for s in cat["skills"] if "Curse" in (s.get("tags") or "")]
    for c in cat["classes"]:
        for asc in c["ascendancies"]:
            for s in curses:
                for b in budgets:
                    jobs.append({"classId": c["id"], "class": c["name"], "ascendancy": asc, "gem": s["name"],
                                 "gemId": s["gemId"], "weaponType": "Staff", "supports": [], "tree": [], "ascNodes": [],
                                 "budget": b, "why": "maldición"})
    for j in jobs:
        j["key"] = f'{row_key(j)}|{j["budget"]}'
    jobs.sort(key=lambda j: j["key"])
    return jobs


CAPS = {"barato": 10, "medio": 50, "caro": float("inf")}   # = CAP de phase2.lua (divines)


MODE = os.environ.get("P2_MODE", "single")   # single | area | defense (ver phase2.lua)


def part_factor(r: dict) -> float:
    """Frecuencia de las partes que piden jefe congelado/aturdido en filas medidas antes de que screen.lua la aplicase
    (PART_RATE). Solo ordena candidatas: la reconstrucción vuelve a elegir y medir la parte."""
    v = r.get("variant") or {}
    if v.get("rate") is not None:
        return 1.0
    return {"Tasalio's Charge/Implosion": .05, "Tasalio's Charge/Explosion": .05, "Snipe/Icy Blast": .3, "Snap/Cold": .3,
            "Elemental Sundering/Cold": .5, "Detonate Living/Explosion": .02, "Boneshatter/Shockwave": .15,
            "Siphoning Strike/Shockwave": .5}.get(f'{r["gem"]}/{v.get("label")}', 1.0)


# Muy jugadas en poe.ninja: se rehacen siempre aunque no estén entre las 150.
REST = os.environ.get("P2_REST") == "1"   # segunda tanda (ver combo_jobs)
# Parejas de builds reales que Hugo ha enlazado: se miden siempre.
REAL_PAIRS = {("Acolyte of Chayula", "Eviscerate"), ("Master at Arms", "Eviscerate"), ("Master at Arms", "Infernal Step")}
POPULAR = ("Sandblast", "Shield Wall", "Infernal Step")


# Lo que inflaban en la fase 2 los soportes con condición de uso que PoB no descuenta (ver CONDITIONAL en screen.lua).
FREE_SUPPORTS = {"Zerphi's Infamy": 1.5, "Garukhan's Resolve": 1.28, "Hit and Run": 1.4}


def support_factor(r):
    f = 1.0
    for s in r.get("supports") or []:
        f /= FREE_SUPPORTS.get(s, 1.0)
    return f


def combo_jobs(per_gain=7, per_mode=7) -> list[dict]:
    """Fase 5: reconstruir builds alrededor de sus mejores combos (results/combos) en los 3 presupuestos.

    Por ascensión y modo (P2_MODE) se cogen las habilidades con mejor estimación: 7 por objetivo + combo y 7 por
    la métrica del modo (DPS jefe, DPS × enemigos alcanzados, o DPS × golpe máximo^1,5). Para cada una: sin combo,
    sus 3 mejores combos y, con arma a dos manos, Giant's Blood. Un combo entra en un presupuesto si cabe.
    """
    combos = {d["key"]: d for d in map(json.loads, gzip.open(ROOT / "results" / "combos" / "raw.jsonl.gz", "rt"))
              if not d.get("error")}
    p2 = {d["key"]: d for d in map(json.loads, gzip.open(ROOT / "results" / "phase2_all" / "raw.jsonl.gz", "rt"))
          if not d.get("error") and d.get("items")}
    prices = json.loads((ROOT / "results" / "prices.json").read_text())["uniques"]
    cid = {c["name"]: c["id"] for c in json.loads((SCREEN_OUT / "catalogo.json").read_text())["classes"]}
    by_asc = {}
    for k, c in combos.items():
        if k in p2:
            by_asc.setdefault(c["ascendancy"], []).append(c)
    from optimizer.phase2_report import boss_factor
    from optimizer.realistic import map_clear
    wtype = {}
    for f in ("sword", "axe", "mace"):
        txt = (SRC / "Data" / "Bases" / f"{f}.lua").read_text()
        wtype.update(re.findall(r'name = "([^"]+)",\s*type = "([^"]+)"', txt))
    chosen, by_skill = [], {}
    for asc, lst in by_asc.items():
        def best(c, key, field):
            l = c.get(key) or []
            return max([x.get(field) or 0 for x in l] + [0])
        real = lambda c: max(boss_factor(p2[c["key"]])[0] * part_factor(p2[c["key"]]) * support_factor(p2[c["key"]]), 1e-3)   # uso real contra un jefe
        picks = {}
        for c in sorted(lst, key=lambda c: -(c["baseObj"] + math.log(real(c)) + max(best(c, "topGain", "gain"), 0)))[:per_gain]:
            picks[c["key"]] = c
        dps = lambda c: c["baseDPS"] * max(best(c, "topDPS", "dpsRatio"), 1) * real(c)
        hit = lambda c: c["basePool"] * max(best(c, "topPool", "poolRatio"), 1)   # golpe máximo del peor tipo
        score = {"single": dps, "area": lambda c: 1 / map_clear({"gem": c["gem"], "DPS": dps(c) / real(c), "Speed": p2[c["key"]].get("Speed"),
                                                          "targets": c.get("targets")}, real(c)),
                 "defense": lambda c: dps(c) * hit(c) ** 1.5}[MODE]
        for c in sorted(lst, key=lambda c: -score(c))[:per_mode]:
            picks[c["key"]] = c
        chosen += picks.values()
        for c in lst:   # mejor ascensión de cada habilidad
            sc = score(c)
            if sc > by_skill.get(c["gem"], (0,))[0]:
                by_skill[c["gem"]] = (sc, c)
    # Además, las 150 mejores habilidades distintas, cada una con su mejor ascensión: si no, cuatro o cinco
    # habilidades llenan los huecos de todas las ascensiones y builds como Sandblast nunca se rehacen.
    have = {c["key"] for c in chosen}
    top = sorted(by_skill.values(), key=lambda x: -x[0])
    extra = [c for i, (_, c) in enumerate(top) if (i < 150 or c["gem"] in POPULAR) and c["key"] not in have]
    extra_keys = {c["key"] for c in extra}
    chosen += extra
    if REST:
        # Segunda tanda: cada ascensión solo rehace sus ~14 mejores habilidades, así que una habilidad muy buena puede
        # quedar sin medir en la segunda o tercera mejor ascensión (Eviscerate con Acolyte o Master at Arms).
        have = {c["key"] for c in chosen}
        by_gem = {}
        for lst in by_asc.values():
            for c in lst:
                by_gem.setdefault(c["gem"], []).append((score(c), c))
        chosen = []
        for i, (_, c0) in enumerate(top):
            if i >= 60 and c0["gem"] not in POPULAR:
                continue
            l = sorted(by_gem[c0["gem"]], key=lambda x: -x[0])
            chosen += [c for n, (sc, c) in enumerate(l) if c["key"] not in have and
                       ((n < 5 and sc >= 0.3 * l[0][0]) or (c["ascendancy"], c["gem"]) in REAL_PAIRS)]
        chosen += [c for lst in by_asc.values() for c in lst if (c["ascendancy"], c["gem"]) in REAL_PAIRS
                   and c["key"] not in have and c not in chosen]
        extra_keys = {c["key"] for c in chosen}
    jobs = []
    for c in chosen:
        r = p2[c["key"]]
        variants, seen = [None], set()
        for key, n in (("topGain", 2), ("topPool" if MODE == "defense" else "topDPS", 1)):
            for x in (c.get(key) or [])[:n]:
                sig = "+".join(sorted(x["pieces"]))
                if sig not in seen:
                    seen.add(sig)
                    variants.append(x)
        if c["key"] in extra_keys:
            variants = variants[:2]
        # Dos armas a dos manos (o con escudo) piden Giant's Blood y mucha Fuerza: solo sale a cuenta rehaciendo la
        # build entera, así que se prueba siempre como variante propia.
        if wtype.get((r["items"].get("Weapon 1") or {}).get("base")) in ("Two Hand Sword", "Two Hand Axe", "Two Hand Mace"):
            variants.append({"pieces": ["Giant's Blood"], "items": [], "nodes": ["Giant's Blood"]})
            # Treefingers da Giant's Blood sin gastar puntos y quita el requisito de Fuerza del arma principal (0,1 div).
            variants.append({"pieces": ["Treefingers"], "items": [{"slot": "Gloves", "name": "Treefingers"}], "nodes": []})
        base = {k: r.get(k) for k in ("class", "ascendancy", "gem", "gemId", "supports", "tree", "ascNodes", "grantedBy", "variant", "nodeAttr")}
        base["classId"] = cid.get(r["class"])
        base["weapon"] = r["items"].get("Weapon 1", {}).get("base") or "ninguna"
        for v in variants:
            cost = sum(prices.get(i["name"], 0) for i in (v or {}).get("items", []))
            for b in ("barato", "medio", "caro"):
                if cost > CAPS[b]:
                    continue
                j = dict(base, budget=b, why="combo" if v else "base")
                if v:
                    j["forced"] = {"items": v["items"], "nodes": v["nodes"]}
                    j["combo"] = " + ".join(v["pieces"])
                j["key"] = f'{c["key"].rsplit("|", 1)[0]}|{b}|{j.get("combo", "-")}'
                jobs.append(j)
    jobs.sort(key=lambda j: j["key"])
    return jobs


def run_chunk(jobs, lineage, lock, out, progress):
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as f:
        for j in jobs:
            f.write(json.dumps(j) + "\n")
        path = f.name
    env = lua_env({"SCREEN_LINEAGE": "1" if lineage else "0"})
    proc = subprocess.Popen([str(LUAJIT), str(PHASE2), path], cwd=SRC, env=env, stdout=subprocess.PIPE,
                            stderr=subprocess.DEVNULL, text=True, bufsize=1)
    for line in proc.stdout:
        if line.startswith("@@P2@@"):
            d = json.loads(line[6:])
            with lock:
                out.write(json.dumps(d, ensure_ascii=False) + "\n")
                out.flush()
                progress["n"] += 1
                print(f'[{progress["n"]}/{progress["total"]}] {d.get("ascendancy")} · {d.get("gem")} · {d.get("budget")} '
                      f'DPS {d.get("DPS") or 0:,.0f} {d.get("error") or ""}', file=sys.stderr, flush=True)
    proc.wait()
    os.unlink(path)


def merge(folder: Path, update: bool = False) -> int:
    """Junta los trozos. Con update, parte de results/phase2/raw.jsonl.gz y sustituye solo las filas
    que se han vuelto a calcular (relanzamientos parciales con --gems)."""
    OUT.mkdir(parents=True, exist_ok=True)
    rows: dict[str, str] = {}
    if update and (OUT / "raw.jsonl.gz").exists():
        for l in gzip.open(OUT / "raw.jsonl.gz", "rt"):
            if l.strip():
                rows[json.loads(l).get("key")] = l.rstrip("\n")
    n_new = 0
    for p in sorted(folder.rglob("raw.jsonl")):
        for l in p.read_text().splitlines():
            if l.strip():
                rows[json.loads(l).get("key")] = l
                n_new += 1
    with gzip.open(OUT / "raw.jsonl.gz", "wt") as g:
        for l in rows.values():
            g.write(l + "\n")
    print(f"{len(rows)} resultados ({n_new} nuevos)", file=sys.stderr)
    return 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--merge", default="")
    ap.add_argument("--update", action="store_true", help="con --merge: sustituir solo las filas recalculadas")
    ap.add_argument("--gems", default="", help="solo estas habilidades (relanzamiento parcial)")
    ap.add_argument("--combos", action="store_true",
                    help="reconstrucción alrededor de los combos de results/combos (usar con P2_DIR=final)")
    ap.add_argument("--all", action="store_true",
                    help="todas las parejas ascensión × habilidad, presupuesto medio (usar con P2_ROUNDS=1 y P2_DIR=phase2_all)")
    args = ap.parse_args(argv)
    if args.merge:
        return merge(Path(args.merge), args.update)
    jobs = all_pairs() if args.all else combo_jobs() if args.combos else candidates()
    fill = os.environ.get("P2_FILL")   # lista de claves que faltan por calcular, por modo (ver final_fill.yml)
    if fill:
        global REST
        REST = True
        known = {j["key"] for j in jobs}
        jobs += [j for j in (combo_jobs() if MODE != "defense" else []) if j["key"] not in known]
        REST = False
        keys = set(json.loads((ROOT / fill).read_text())[MODE])
        jobs = sorted((j for j in jobs if j["key"] in keys), key=lambda j: j["key"])
    if args.gems:
        want = {g.strip() for g in args.gems.split(",")}
        jobs = [j for j in jobs if j["gem"] in want]
    if args.list:
        from collections import Counter
        print(len(jobs), "trabajos", Counter(j["why"] for j in jobs), Counter(j["budget"] for j in jobs))
        return 0
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        jobs = jobs[i::n]
    OUT.mkdir(parents=True, exist_ok=True)
    raw = OUT / "raw.jsonl"
    done = {json.loads(l).get("key") for l in raw.read_text().splitlines()} if raw.exists() else set()
    todo = [j for j in jobs if j["key"] not in done]
    if args.limit:
        todo = todo[:args.limit]
    pr = json.loads((ROOT / "results" / "prices.json").read_text())
    for j in todo:
        j["prices"] = pr["uniques"]
        j["lineagePrices"] = pr.get("lineage", {})
        j["runePrices"] = pr.get("runes", {})
    print(f"{len(jobs)} trabajos, {len(todo)} por hacer ({args.jobs} procesos)", file=sys.stderr)
    if not todo:
        return 0
    # Soportes de linaje en todos los presupuestos, filtrados por precio en phase2.lua.
    chunks = [(todo[i::args.jobs], True) for i in range(args.jobs)]
    lock = threading.Lock()
    progress = {"n": 0, "total": len(todo)}
    with open(raw, "a") as out:
        ts = [threading.Thread(target=run_chunk, args=(c, lin, lock, out, progress)) for c, lin in chunks if c]
        for t in ts:
            t.start()
        for t in ts:
            t.join()
    return 0


if __name__ == "__main__":
    sys.exit(main())
