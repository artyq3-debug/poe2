"""Fase 2 (búsqueda profunda): equipo realista por presupuesto, únicos, soportes de linaje,
árbol y ascensión re-optimizados (optimizer/phase2.lua) sobre los candidatos del cribado.

Candidatos (≈ 250 + maldiciones):
  * por ascensión, las 5 mejores habilidades por DPS contra jefe (realista, optimizer/realistic.py)
    y las 5 con más «ventaja» de la ascensión (DPS ≥ 10.000), sin repetir;
  * cada maldición en cada ascensión (presupuestos medio y caro): sin daño propio, pero un soporte
    puede crear una habilidad que sí lo tiene (p. ej. Doedre's Undoing → Dark Consequences).
Presupuestos: barato, medio, caro. Los soportes de linaje solo en «caro» (son objetos caros).

Uso:
    python3 -m optimizer.phase2 --list                     → cuántos trabajos hay
    python3 -m optimizer.phase2 --jobs N [--shard I/N]     → results/phase2/raw.jsonl (reanudable)
    python3 -m optimizer.phase2 --merge carpeta            → results/phase2/raw.jsonl.gz
"""
from __future__ import annotations

import argparse
import gzip
import json
import os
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
OUT = ROOT / "results" / "phase2"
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


def merge(folder: Path) -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    seen, n = set(), 0
    with gzip.open(OUT / "raw.jsonl.gz", "wt") as g:
        for p in sorted(folder.rglob("raw.jsonl")):
            for l in p.read_text().splitlines():
                d = json.loads(l)
                if d.get("key") not in seen:
                    seen.add(d.get("key"))
                    g.write(l + "\n")
                    n += 1
    print(f"{n} resultados", file=sys.stderr)
    return 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--merge", default="")
    args = ap.parse_args(argv)
    if args.merge:
        return merge(Path(args.merge))
    jobs = candidates()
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
    prices = json.loads((ROOT / "results" / "prices.json").read_text())["uniques"]
    for j in todo:
        j["prices"] = prices
    print(f"{len(jobs)} trabajos, {len(todo)} por hacer ({args.jobs} procesos)", file=sys.stderr)
    if not todo:
        return 0
    # Reparto: caro (con linaje) y el resto en procesos distintos, intercalando para equilibrar.
    groups = [[j for j in todo if j["budget"] == "caro"], [j for j in todo if j["budget"] != "caro"]]
    chunks = []
    for lineage, g in ((True, groups[0]), (False, groups[1])):
        k = max(1, round(args.jobs * len(g) / len(todo))) if g else 0
        chunks += [(g[i::k], lineage) for i in range(k)]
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
