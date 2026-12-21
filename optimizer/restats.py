"""Añade a results/<dir>/raw.jsonl.gz las estadísticas que falten (golpe máximo por tipo, evasión, bloqueo)
reconstruyendo cada build con optimizer/restats.lua, sin re-optimizar. Las builds que ya las tienen se saltan.

Uso: python3 -m optimizer.restats final [--jobs N]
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


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("dir")
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    args = ap.parse_args(argv)
    path = ROOT / "results" / args.dir / "raw.jsonl.gz"
    rows = [json.loads(l) for l in gzip.open(path, "rt")]
    cid = {c["name"]: c["id"] for c in json.loads((SCREEN_OUT / "catalogo.json").read_text())["classes"]}
    todo = [r for r in rows if not r.get("error") and r.get("items") and "PhysMaxHit" not in r]
    print(f"{len(todo)} de {len(rows)} builds sin golpe máximo", file=sys.stderr)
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

    ts = [threading.Thread(target=run, args=(todo[i::args.jobs],)) for i in range(args.jobs)]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    n = 0
    for r in rows:
        d = got.get(r.get("key"))
        if d and not d.get("error"):
            for k in ("PhysMaxHit", "FireMaxHit", "ColdMaxHit", "LightningMaxHit", "ChaosMaxHit", "EvadeChance", "BlockChance"):
                r[k] = d.get(k)
            n += 1
    with gzip.open(path, "wt") as g:
        for r in rows:
            g.write(json.dumps(r, ensure_ascii=False) + "\n")
    print(f"{n} builds actualizadas", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
