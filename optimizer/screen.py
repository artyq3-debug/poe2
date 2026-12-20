"""Fase 1 (cribado): lanza optimizer/screen.lua en paralelo para todas las clases × habilidades.

Uso:
    python3 -m optimizer.screen [--jobs N] [--limit N] [--classes Warrior,Witch] [--skills "Molten Blast,Spark"]
    python3 -m optimizer.screen --granted   # fase 1b: habilidades que da un nodo de ascensión

Es reanudable: cada trabajo terminado se apunta en results/screen/done.txt y sus resultados
en results/screen/raw.jsonl (una línea por clase de ascensión × habilidad). Si se corta,
al relanzarlo sigue por donde iba. Los trabajos se barajan con semilla fija para que un
resultado parcial sea una muestra sin sesgo de todas las clases.
"""
from __future__ import annotations

import argparse
import json
import os
import random
import subprocess
import sys
import tempfile
import threading
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "vendor" / "PathOfBuilding-PoE2" / "src"
LUAJIT = ROOT / "vendor" / "LuaJIT" / "src" / "luajit"
SCREEN = ROOT / "optimizer" / "screen.lua"
OUT = ROOT / "results" / "screen"


def lua_env(extra: dict | None = None) -> dict:
    env = dict(os.environ,
               LUA_PATH="../runtime/lua/?.lua;../runtime/lua/?/init.lua;./?.lua",
               LUA_CPATH="../../luautf8/?.so")
    env.update(extra or {})
    return env


def catalog() -> tuple[list[dict], list[dict]]:
    """Habilidades candidatas y clases, según los datos de PoB."""
    p = subprocess.run([str(LUAJIT), str(SCREEN), "--skills"], cwd=SRC, env=lua_env(),
                       capture_output=True, text=True, check=True)
    skills = [json.loads(l[9:]) for l in p.stdout.splitlines() if l.startswith("@@SKILL@@")]
    classes = [json.loads(l[9:]) for l in p.stdout.splitlines() if l.startswith("@@CLASS@@")]
    return skills, sorted(classes, key=lambda c: c["id"])


def done_from_raw(path: Path) -> set[str]:
    """Trabajos terminados según raw.jsonl (cada trabajo deja al menos una línea)."""
    out = set()
    if path.exists():
        for l in path.read_text().splitlines():
            r = json.loads(l)
            if "classId" in r and "gemId" in r:
                out.add(r.get("job") or f'{r["classId"]}\t{r["gemId"]}')
    return out


def granted() -> list[dict]:
    p = subprocess.run([str(LUAJIT), str(SCREEN), "--granted"], cwd=SRC, env=lua_env(),
                       capture_output=True, text=True, check=True)
    return [json.loads(l[9:]) for l in p.stdout.splitlines() if l.startswith("@@GRANT@@")]


def worker(jobs: list[str], lock: threading.Lock, raw, done, progress: dict) -> None:
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as f:
        f.write("".join(j + "\n" for j in jobs))
        listfile = f.name
    proc = subprocess.Popen([str(LUAJIT), str(SCREEN), "--run", listfile], cwd=SRC, env=lua_env(),
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, bufsize=1)
    for line in proc.stdout:
        if line.startswith("@@RESULT@@"):
            with lock:
                raw.write(line[10:])
                raw.flush()
        elif line.startswith("@@DONE@@"):
            with lock:
                done.write(line[8:])
                done.flush()
                progress["n"] += 1
                n, total, t0 = progress["n"], progress["total"], progress["t0"]
                eta = (time.time() - t0) / n * (total - n)
                print(f"[{n}/{total}] {line[8:].strip()}  (quedan ~{eta / 60:.0f} min)", file=sys.stderr, flush=True)
    proc.wait()
    os.unlink(listfile)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--limit", type=int, default=0, help="máximo de trabajos en esta tanda (0 = todos)")
    ap.add_argument("--classes", default="", help="lista de clases separadas por comas")
    ap.add_argument("--skills", default="", help="lista de habilidades separadas por comas")
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--granted", action="store_true", help="fase 1b: habilidades concedidas por la ascensión")
    ap.add_argument("--only-new", action="store_true",
                    help="solo habilidades que no están en results/screen/raw.jsonl.gz (ampliaciones del catálogo)")
    ap.add_argument("--shard", default="", help="I/N: hacer solo el trozo I (0..N-1) de N, para repartir entre máquinas")
    args = ap.parse_args(argv)

    if not LUAJIT.exists():
        print("Falta el motor: ejecuta ./setup.sh", file=sys.stderr)
        return 2
    OUT.mkdir(parents=True, exist_ok=True)
    skills, classes = catalog()
    (OUT / "catalogo.json").write_text(json.dumps({"skills": skills, "classes": classes}, indent=1, ensure_ascii=False))
    if args.classes:
        want = {c.strip() for c in args.classes.split(",")}
        classes = [c for c in classes if c["name"] in want]
    if args.skills:
        want = {s.strip() for s in args.skills.split(",")}
        skills = [s for s in skills if s["name"] in want]
    if args.only_new and (OUT / "raw.jsonl.gz").exists():
        import gzip
        have = {json.loads(l).get("gemId") for l in gzip.open(OUT / "raw.jsonl.gz", "rt") if l.strip()}
        skills = [s for s in skills if s["gemId"] not in have]
        print(f"{len(skills)} habilidades nuevas", file=sys.stderr)

    if args.granted:
        gr = granted()
        (OUT / "concedidas.json").write_text(json.dumps(gr, indent=1, ensure_ascii=False))
        gr = [g for g in gr if any(c["id"] == g["classId"] for c in classes)]
        jobs = sorted({f'{g["classId"]}\t{g["gemId"]}\t{g["ascId"]}\t{g["nodeId"]}' for g in gr})
    else:
        jobs = [f'{c["id"]}\t{s["gemId"]}' for c in classes for s in skills]
    random.Random(args.seed).shuffle(jobs)
    done_path = OUT / "done.txt"
    finished = set()
    if done_path.exists():
        finished = set(done_path.read_text().splitlines())
    finished |= done_from_raw(OUT / "raw.jsonl")
    if args.shard:
        i, n = (int(x) for x in args.shard.split("/"))
        jobs = jobs[i::n]
    todo = [j for j in jobs if j not in finished]
    if args.limit:
        todo = todo[:args.limit]
    print(f"{len(jobs)} trabajos, {len(jobs) - len([j for j in jobs if j not in finished])} hechos, "
          f"{len(todo)} en esta tanda ({args.jobs} procesos)", file=sys.stderr)
    if not todo:
        return 0

    # Reparto intercalado para que cada proceso tenga trabajos de todo tipo.
    chunks = [todo[i::args.jobs] for i in range(args.jobs)]
    lock = threading.Lock()
    progress = {"n": 0, "total": len(todo), "t0": time.time()}
    with open(OUT / "raw.jsonl", "a") as raw, open(done_path, "a") as done:
        threads = [threading.Thread(target=worker, args=(c, lock, raw, done, progress)) for c in chunks if c]
        for t in threads:
            t.start()
        for t in threads:
            t.join()
    return 0


if __name__ == "__main__":
    sys.exit(main())
