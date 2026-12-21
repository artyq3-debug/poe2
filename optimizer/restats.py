"""Añade a results/<dir>/raw.jsonl.gz las estadísticas que falten (golpe máximo por tipo, evasión, bloqueo)
reconstruyendo cada build con optimizer/restats.lua, sin re-optimizar. Las builds que ya las tienen se saltan.

Uso: python3 -m optimizer.restats final [--jobs N]
     python3 -m optimizer.restats final final_tank --shard I/N --out trozo.jsonl   (solo calcula)
     python3 -m optimizer.restats final final_tank --apply carpeta               (aplica los trozos)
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
LUA = ROOT / "optimizer" / "restats.lua"


KEYS = ("PhysMaxHit", "FireMaxHit", "ColdMaxHit", "LightningMaxHit", "ChaosMaxHit", "EvadeChance", "BlockChance")


def compute(todo, jobs, cid):
    got, lock = {}, threading.Lock()

    def run(chunk):
        with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as f:
            for r in chunk:
                f.write(json.dumps(dict(r, classId=cid.get(r["class"]), log=None)) + "\n")
            p = f.name
        proc = subprocess.Popen([str(LUAJIT), str(LUA), p], cwd=SRC, env=lua_env({"SCREEN_LINEAGE": "1"}),
                                stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, bufsize=1)
        for line in proc.stdout:
            if line.startswith("@@RS@@"):
                d = json.loads(line[6:])
                with lock:
                    got[d["key"]] = d
        proc.wait()
        os.unlink(p)

    ts = [threading.Thread(target=run, args=(todo[i::jobs],)) for i in range(jobs)]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    return got


def apply(dirs, got):
    for d in dirs:
        path = ROOT / "results" / d / "raw.jsonl.gz"
        rows = [json.loads(l) for l in gzip.open(path, "rt")]
        n = 0
        for r in rows:
            x = got.get(f'{d}#{r.get("key")}') or got.get(r.get("key"))
            if x and not x.get("error"):
                for k in KEYS:
                    r[k] = x.get(k)
                n += 1
        with gzip.open(path, "wt") as g:
            for r in rows:
                g.write(json.dumps(r, ensure_ascii=False) + "\n")
        print(f"{d}: {n} builds actualizadas", file=sys.stderr)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("dirs", nargs="+")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--out", default="")
    ap.add_argument("--apply", default="")
    args = ap.parse_args(argv)
    if args.apply:
        got = {}
        for p in Path(args.apply).rglob("*.jsonl"):
            for l in p.read_text().splitlines():
                d = json.loads(l)
                got[d["key"]] = d
        apply(args.dirs, got)
        return 0
    cid = {c["name"]: c["id"] for c in json.loads((SCREEN_OUT / "catalogo.json").read_text())["classes"]}
    todo = []
    for d in args.dirs:
        for l in gzip.open(ROOT / "results" / d / "raw.jsonl.gz", "rt"):
            r = json.loads(l)
            if not r.get("error") and r.get("items") and "PhysMaxHit" not in r:
                r["key"] = f'{d}#{r["key"]}'   # la misma build puede estar en las dos pasadas
                todo.append(r)
    todo.sort(key=lambda r: r["key"])
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        todo = todo[i::n]
    print(f"{len(todo)} builds sin golpe máximo", file=sys.stderr)
    got = compute(todo, args.jobs, cid)
    if args.out:
        with open(args.out, "w") as f:
            for d in got.values():
                f.write(json.dumps(d) + "\n")
    else:
        apply(args.dirs, got)
    return 0


if __name__ == "__main__":
    sys.exit(main())
