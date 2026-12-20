"""Fase 4 (combos de 1–3 piezas) sobre TODAS las builds de la fase 2 completa (optimizer/combos.lua).

Uso:
    python3 -m optimizer.combos --list
    python3 -m optimizer.combos --jobs N [--shard I/N]   → results/combos/raw.jsonl (reanudable)
    python3 -m optimizer.combos --merge carpeta          → results/combos/raw.jsonl.gz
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
from pathlib import Path

from optimizer.screen import LUAJIT, OUT as SCREEN_OUT, SRC, lua_env

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / "combos"
SRC_P2 = ROOT / "results" / "phase2_all" / "raw.jsonl.gz"
LUA = ROOT / "optimizer" / "combos.lua"


def done_keys() -> set:
    p = OUT / "raw.jsonl.gz"
    return {json.loads(l).get("key") for l in gzip.open(p, "rt")} if p.exists() else set()


def bases() -> list[dict]:
    rows = [json.loads(l) for l in gzip.open(SRC_P2, "rt")]
    rows = [r for r in rows if not r.get("error") and r.get("DPS") and r.get("items")]
    cid = {c["name"]: c["id"] for c in json.loads((SCREEN_OUT / "catalogo.json").read_text())["classes"]}
    for r in rows:
        r["classId"] = cid.get(r["class"])
        r.pop("log", None)
    rows.sort(key=lambda r: r["key"])
    return rows


def run_chunk(items, lock, out, progress):
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as f:
        for b in items:
            f.write(json.dumps(b) + "\n")
        path = f.name
    proc = subprocess.Popen([str(LUAJIT), str(LUA), path], cwd=SRC, env=lua_env({"SCREEN_LINEAGE": "1"}),
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, bufsize=1)
    for line in proc.stdout:
        if line.startswith("@@P4@@"):
            d = json.loads(line[6:])
            with lock:
                out.write(json.dumps(d, ensure_ascii=False) + "\n")
                out.flush()
                progress["n"] += 1
                print(f'[{progress["n"]}/{progress["total"]}] {d.get("ascendancy")} · {d.get("gem")} '
                      f'{round(d.get("seconds") or 0)} s {d.get("error") or ""}', file=sys.stderr, flush=True)
    proc.wait()
    os.unlink(path)


def merge(folder: Path) -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    parts = sorted(folder.rglob("raw.jsonl"))
    if not parts:
        print("sin trozos: no se toca results/combos", file=sys.stderr)
        return 0
    seen, n = set(), 0
    old = gzip.open(OUT / "raw.jsonl.gz", "rt").read().splitlines() if (OUT / "raw.jsonl.gz").exists() else []
    with gzip.open(OUT / "raw.jsonl.gz", "wt") as g:
        for p in [*parts, None]:
            for l in (p.read_text().splitlines() if p else old):   # lo nuevo primero; lo ya hecho rellena
                d = json.loads(l)
                if d.get("key") not in seen:
                    seen.add(d.get("key"))
                    g.write(l + "\n")
                    n += 1
    print(f"{n} builds", file=sys.stderr)
    return 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--merge", default="")
    ap.add_argument("--fresh", action="store_true", help="repetir también las builds ya hechas")
    args = ap.parse_args(argv)
    if args.merge:
        return merge(Path(args.merge))
    bs = bases()
    if not args.fresh:   # reanudar: lo que ya está en results/combos/raw.jsonl.gz no se repite
        have = done_keys()
        bs = [b for b in bs if b["key"] not in have]
    if args.list:
        print(len(bs), "builds")
        return 0
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        bs = bs[i::n]
    OUT.mkdir(parents=True, exist_ok=True)
    raw = OUT / "raw.jsonl"
    done = {json.loads(l).get("key") for l in raw.read_text().splitlines()} if raw.exists() else set()
    todo = [b for b in bs if b["key"] not in done]
    print(f"{len(bs)} builds, {len(todo)} por hacer", file=sys.stderr)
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
