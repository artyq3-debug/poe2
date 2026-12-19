"""Fase 3 (caza de sinergias por pares) sobre las mejores builds de la fase 2 (optimizer/phase3.lua).

Bases: por ascensión, las 2 mejores builds por DPS contra jefe en los presupuestos medio y caro
(≈ 100 bases). Pares: único × keystone, único × notable de ascensión, keystone × notable de
ascensión, soporte de linaje × único y soporte de linaje × keystone.

Uso:
    python3 -m optimizer.phase3 --list
    python3 -m optimizer.phase3 --jobs N [--shard I/N]   → results/phase3/raw.jsonl (reanudable)
    python3 -m optimizer.phase3 --merge carpeta          → results/phase3/raw.jsonl.gz
"""
from __future__ import annotations

import argparse
import gzip
import json
import os
import subprocess
import sys
import tempfile
import threading
from collections import defaultdict
from pathlib import Path

from optimizer.screen import LUAJIT, OUT as SCREEN_OUT, SRC, lua_env

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / "phase3"
PHASE3 = ROOT / "optimizer" / "phase3.lua"
PER_ASC = 2


def bases() -> list[dict]:
    from optimizer.phase2_report import ratios
    rows = [json.loads(l) for l in gzip.open(ROOT / "results" / "phase2" / "raw.jsonl.gz", "rt")]
    rows = [r for r in rows if not r.get("error") and r.get("DPS") and r.get("items")]
    rat = ratios()
    cid = {c["name"]: c["id"] for c in json.loads((SCREEN_OUT / "catalogo.json").read_text())["classes"]}
    by = defaultdict(list)
    for r in rows:
        r["boss"] = r["DPS"] * rat.get((r["ascendancy"], r["gem"]), (1.0, None))[0]
        r["classId"] = cid.get(r["class"])
        if r["budget"] in ("medio", "caro"):
            by[(r["ascendancy"], r["budget"])].append(r)
    out = []
    for lst in by.values():
        seen = set()
        for r in sorted(lst, key=lambda r: -r["boss"]):
            if r["gem"] not in seen:
                seen.add(r["gem"])
                out.append(r)
            if len(seen) >= PER_ASC:
                break
    out.sort(key=lambda r: r["key"])
    return out


def run_chunk(items, lock, out, progress):
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as f:
        for b in items:
            f.write(json.dumps(b) + "\n")
        path = f.name
    proc = subprocess.Popen([str(LUAJIT), str(PHASE3), path], cwd=SRC, env=lua_env({"SCREEN_LINEAGE": "1"}),
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, bufsize=1)
    for line in proc.stdout:
        if line.startswith("@@P3@@"):
            d = json.loads(line[6:])
            with lock:
                out.write(json.dumps(d, ensure_ascii=False) + "\n")
                out.flush()
                progress["n"] += 1
                print(f'[{progress["n"]}/{progress["total"]}] {d.get("ascendancy")} · {d.get("gem")} · {d.get("budget")} '
                      f'{d.get("error") or ""}', file=sys.stderr, flush=True)
    proc.wait()
    os.unlink(path)


def merge(folder: Path) -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    if not list(folder.rglob("raw.jsonl")):
        print("sin trozos: no se toca results/phase3", file=sys.stderr)
        return 0
    seen, n = set(), 0
    with gzip.open(OUT / "raw.jsonl.gz", "wt") as g:
        for p in sorted(folder.rglob("raw.jsonl")):
            for l in p.read_text().splitlines():
                d = json.loads(l)
                if d.get("key") not in seen:
                    seen.add(d.get("key"))
                    g.write(l + "\n")
                    n += 1
    print(f"{n} bases", file=sys.stderr)
    return 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--merge", default="")
    args = ap.parse_args(argv)
    if args.merge:
        return merge(Path(args.merge))
    # results/phase2/STALE guarda el hash de unos resultados de la fase 2 ya descartados (p. ej. la v1,
    # que contaba habilidades que solo salen al morir un enemigo): con esos no se hace la fase 3.
    stale = ROOT / "results" / "phase2" / "STALE"
    if stale.exists():
        import hashlib
        h = hashlib.sha256((ROOT / "results" / "phase2" / "raw.jsonl.gz").read_bytes()).hexdigest()
        if h in stale.read_text().split():
            print("resultados de la fase 2 descartados (STALE): no se hace la fase 3", file=sys.stderr)
            return 0
    bs = bases()
    if args.list:
        print(len(bs), "bases")
        return 0
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        bs = bs[i::n]
    OUT.mkdir(parents=True, exist_ok=True)
    raw = OUT / "raw.jsonl"
    done = {json.loads(l).get("key") for l in raw.read_text().splitlines()} if raw.exists() else set()
    todo = [b for b in bs if b["key"] not in done]
    print(f"{len(bs)} bases, {len(todo)} por hacer", file=sys.stderr)
    if not todo:
        return 0
    chunks = [todo[i::args.jobs] for i in range(args.jobs)]
    lock = threading.Lock()
    progress = {"n": 0, "total": len(todo)}
    with open(raw, "a") as out:
        ts = [threading.Thread(target=run_chunk, args=(c, lock, out, progress)) for c in chunks if c]
        for t in ts:
            t.start()
        for t in ts:
            t.join()
    return 0


if __name__ == "__main__":
    sys.exit(main())
