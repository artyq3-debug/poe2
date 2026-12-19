"""Paso 1 (entrada): guarda builds desde códigos/enlaces de PoB en builds/ladder/<Ascensión>/.

Formato del fichero de entrada (una build por línea; se ignoran líneas vacías y '#'):
    <código PoB o enlace pobb.in / poe2db.tw>   [# nota libre: personaje, posición en el ranking…]

Uso:
    python3 -m ranking.ingest entradas.txt
Cada build se guarda con el hash de su contenido, así que repetir la ingesta no duplica.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path

from . import pobcode

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "builds" / "ladder"


def ingest_line(line: str) -> tuple[str, Path] | None:
    entry, _, note = line.partition("#")
    entry = entry.strip()
    if not entry:
        return None
    xml = pobcode.to_xml(entry)
    attrs = pobcode.build_attrs(xml)
    asc = attrs.get("ascendClassName") or "None"
    if asc == "None":
        asc = "_sin_ascension_" + attrs.get("className", "desconocida")
    digest = hashlib.sha1(xml.encode()).hexdigest()[:12]
    folder = OUT / asc.replace(" ", "_")
    folder.mkdir(parents=True, exist_ok=True)
    path = folder / f"{digest}.xml"
    path.write_text(xml, encoding="utf-8")
    meta = {"source": entry if len(entry) < 200 else "code", "note": note.strip(),
            "class": attrs.get("className"), "ascendancy": attrs.get("ascendClassName"),
            "level": attrs.get("level")}
    path.with_suffix(".json").write_text(json.dumps(meta, ensure_ascii=False, indent=1))
    return asc, path


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("input", nargs="?", default="-", help="fichero de entradas ('-' = stdin)")
    args = ap.parse_args(argv)
    lines = sys.stdin if args.input == "-" else open(args.input, encoding="utf-8")
    ok = bad = 0
    for i, line in enumerate(lines, 1):
        if line.lstrip().startswith("#"):
            continue
        try:
            r = ingest_line(line)
        except Exception as e:  # noqa: BLE001 — se informa y se sigue con la siguiente
            print(f"línea {i}: ERROR {e}", file=sys.stderr)
            bad += 1
            continue
        if r:
            ok += 1
            print(f"línea {i}: {r[0]} → {r[1].relative_to(ROOT)}")
    print(f"{ok} builds guardadas, {bad} con error", file=sys.stderr)
    return 0 if bad == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
