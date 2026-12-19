"""Paso 2: evalúa todas las builds con engine/eval.lua (configuración fija) → results/raw.jsonl.

Uso:
    python3 -m ranking.evaluate [carpeta_builds] [--jobs N] [--config reset|keep] [--force]
Por defecto evalúa builds/ladder/**.xml con config 'reset' (jefe pinnacle, sin la
configuración del autor) y reutiliza los resultados ya calculados (caché por hash del XML).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "vendor" / "PathOfBuilding-PoE2" / "src"
LUAJIT = ROOT / "vendor" / "LuaJIT" / "src" / "luajit"
EVAL = ROOT / "engine" / "eval.lua"


def file_hash(p: Path) -> str:
    return hashlib.sha1(p.read_bytes()).hexdigest()[:12]


def run_chunk(paths: list[Path], config: str) -> list[dict]:
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as f:
        f.write("\n".join(str(p.resolve()) for p in paths))
        listfile = f.name
    env = dict(os.environ,
               LUA_PATH="../runtime/lua/?.lua;../runtime/lua/?/init.lua;./?.lua",
               LUA_CPATH="../../luautf8/?.so",
               POE2_CONFIG=config)
    proc = subprocess.run([str(LUAJIT), str(EVAL), "--list", listfile], cwd=SRC, env=env,
                          capture_output=True, text=True)
    os.unlink(listfile)
    out = [json.loads(l.split("@@RESULT@@", 1)[1]) for l in proc.stdout.splitlines() if "@@RESULT@@" in l]
    if len(out) < len(paths):  # el proceso murió a medias: marca las que faltan
        done = {r["file"] for r in out}
        tail = proc.stderr.strip().splitlines()[-1:] or ["sin salida"]
        out += [{"file": str(p.resolve()), "config": config, "error": "proceso abortado: " + tail[0]}
                for p in paths if str(p.resolve()) not in done]
    return out


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("builds", nargs="?", default=str(ROOT / "builds" / "ladder"))
    ap.add_argument("--out", default=str(ROOT / "results" / "raw.jsonl"))
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 2)
    ap.add_argument("--config", choices=["reset", "keep"], default="reset")
    ap.add_argument("--chunk", type=int, default=40, help="builds por proceso de LuaJIT")
    ap.add_argument("--force", action="store_true", help="recalcular aunque estén en caché")
    args = ap.parse_args(argv)

    if not LUAJIT.exists():
        print("Falta el motor: ejecuta ./setup.sh", file=sys.stderr)
        return 2
    paths = sorted(Path(args.builds).rglob("*.xml"))
    out_path = Path(args.out)
    cached: dict[tuple[str, str], dict] = {}
    if out_path.exists() and not args.force:
        for line in out_path.read_text().splitlines():
            r = json.loads(line)
            if "hash" in r and "error" not in r:
                cached[(r["hash"], r["config"])] = r
    hashes = {p: file_hash(p) for p in paths}
    todo = [p for p in paths if (hashes[p], args.config) not in cached]
    print(f"{len(paths)} builds, {len(paths) - len(todo)} en caché, {len(todo)} por evaluar "
          f"({args.jobs} procesos)", file=sys.stderr)

    chunks = [todo[i:i + args.chunk] for i in range(0, len(todo), args.chunk)]
    results = list(cached.values())
    with ThreadPoolExecutor(args.jobs) as ex:
        for i, rs in enumerate(ex.map(lambda c: run_chunk(c, args.config), chunks), 1):
            for r in rs:
                p = Path(r["file"])
                r["hash"] = hashes.get(p) or file_hash(p)
                try:
                    r["file"] = str(p.relative_to(ROOT))
                except ValueError:
                    pass
                meta = p.with_suffix(".json")
                if meta.exists():
                    r["meta"] = json.loads(meta.read_text())
            results += rs
            print(f"  bloque {i}/{len(chunks)}", file=sys.stderr)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w") as f:
        for r in sorted(results, key=lambda r: (r.get("ascendancy") or "", r["file"])):
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    errors = sum(1 for r in results if "error" in r)
    print(f"→ {out_path} ({len(results)} filas, {errors} con error)", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
