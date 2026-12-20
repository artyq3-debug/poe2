"""Detalles de cada fila del cribado: reconstruye la build en PoB (optimizer/screen.lua --inspect)
y guarda lo que hace falta para el informe visual y para el DPS realista: usos por segundo,
crítico, proyectiles, daño por tipo, duración de las dolencias, keystones/notables, etc.

Uso:
    python3 -m optimizer.details [--jobs N] [--shard I/N] [--only-cond]   → results/screen/details.jsonl
    python3 -m optimizer.details --merge carpeta                           → results/screen/details.jsonl.gz

Reanudable: las filas ya hechas en details.jsonl no se repiten.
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

from optimizer.screen import LUAJIT, OUT, SCREEN, SRC, lua_env

RAW = OUT / "raw.jsonl.gz"
DETAILS = OUT / "details.jsonl"
KEEP_OUT = ("ehp",)  # desglose largo del EHP: solo para depurar


def row_key(r: dict) -> str:
    return f'{r.get("classId")}|{r.get("gemId")}|{r.get("ascendancy")}|{r.get("grantedBy") or ""}'


def load_rows(only_cond: bool, only_new: bool = False) -> list[dict]:
    cond = json.loads((OUT / "condicionadas.json").read_text()) if only_cond else {}
    have = set()
    if only_new and (OUT / "details.jsonl.gz").exists():
        have = {row_key(json.loads(l)) for l in gzip.open(OUT / "details.jsonl.gz", "rt")}
    rows = []
    with gzip.open(RAW, "rt") as f:
        for l in f:
            r = json.loads(l)
            if r.get("error") or not r.get("DPS"):
                continue
            if only_cond and r["gem"] not in cond and "Detonate Dead" not in r["gem"]:
                continue
            if only_new and row_key(r) in have:
                continue
            rows.append(r)
    rows.sort(key=row_key)
    return rows


def run_chunk(rows: list[dict], lock: threading.Lock, out, progress: dict) -> None:
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", delete=False) as f:
        for r in rows:
            f.write(json.dumps(r) + "\n")
        path = f.name
    proc = subprocess.Popen([str(LUAJIT), str(SCREEN), "--inspect", path], cwd=SRC, env=lua_env(),
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, bufsize=1)
    for line in proc.stdout:
        if line.startswith("@@INSPECT@@"):
            d = json.loads(line[11:])
            for k in KEEP_OUT:
                d.pop(k, None)
            with lock:
                out.write(json.dumps(d, ensure_ascii=False) + "\n")
                out.flush()
                progress["n"] += 1
                if progress["n"] % 100 == 0:
                    print(f'[{progress["n"]}/{progress["total"]}]', file=sys.stderr, flush=True)
    proc.wait()
    os.unlink(path)


def merge(folder: Path) -> int:
    seen, n = set(), 0
    old = gzip.open(OUT / "details.jsonl.gz", "rt").read().splitlines() if (OUT / "details.jsonl.gz").exists() else []
    with gzip.open(OUT / "details.jsonl.gz", "wt") as g:
        for p in [*sorted(folder.rglob("details.jsonl")), None]:
            lines = p.read_text().splitlines() if p else old  # lo nuevo primero; lo viejo rellena
            for l in lines:
                d = json.loads(l)
                k = row_key(d)
                if k not in seen:
                    seen.add(k)
                    g.write(l + "\n")
                    n += 1
    print(f"{n} filas con detalles", file=sys.stderr)
    return 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--shard", default="")
    ap.add_argument("--only-cond", action="store_true", help="solo habilidades condicionadas y de cadáver")
    ap.add_argument("--only-new", action="store_true", help="solo filas sin detalles todavía")
    ap.add_argument("--merge", default="")
    args = ap.parse_args(argv)
    if args.merge:
        return merge(Path(args.merge))

    rows = load_rows(args.only_cond, args.only_new)
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        rows = rows[i::n]
    done = set()
    if DETAILS.exists():
        done = {row_key(json.loads(l)) for l in DETAILS.read_text().splitlines() if l.strip()}
    todo = [r for r in rows if row_key(r) not in done]
    print(f"{len(rows)} filas, {len(todo)} por hacer ({args.jobs} procesos)", file=sys.stderr)
    if not todo:
        return 0
    chunks = [todo[i::args.jobs] for i in range(args.jobs)]
    lock = threading.Lock()
    progress = {"n": 0, "total": len(todo)}
    with open(DETAILS, "a") as out:
        ts = [threading.Thread(target=run_chunk, args=(c, lock, out, progress)) for c in chunks if c]
        for t in ts:
            t.start()
        for t in ts:
            t.join()
    return 0


if __name__ == "__main__":
    sys.exit(main())
