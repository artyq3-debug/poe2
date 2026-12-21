"""Junta los raw.jsonl de varios trozos (y el raw.jsonl.gz del repo, si existe) sin duplicados.

Uso: python3 -m optimizer.screen_merge <carpeta_con_trozos> <salida.jsonl>
"""
from __future__ import annotations

import gzip
import os
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def key(r: dict) -> tuple:
    return (r.get("job") or f'{r.get("classId")}\t{r.get("gemId")}', r.get("ascendancy"))


def main(argv=None) -> int:
    argv = argv or sys.argv[1:]
    parts, out = Path(argv[0]), Path(argv[1])
    seen, lines = set(), []
    sources = sorted(parts.rglob("raw.jsonl"))
    old = ROOT / "results" / "screen" / "raw.jsonl.gz"
    texts = [p.read_text() for p in sources]
    # SCREEN_FRESH=1 (trigger «mode: fresh»): cribado completo nuevo, sin mezclar con el anterior
    # (p. ej. al cambiar de versión de PoB).
    if old.exists() and os.environ.get("SCREEN_FRESH") != "1":
        texts.append(gzip.open(old, "rt").read())
    for text in texts:
        for l in text.splitlines():
            if not l.strip():
                continue
            k = key(json.loads(l))
            if k not in seen:
                seen.add(k)
                lines.append(l)
    out.write_text("\n".join(lines) + "\n")
    print(f"{len(sources)} trozos → {len(lines)} filas en {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
