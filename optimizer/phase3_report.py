"""Informe de la fase 3 → results/phase3/ranking.md.

Para cada par (A, B) sobre una build base: «ganancia» = DPS/defensa del par frente a la base,
«extra» = lo que añade el par sobre la mejor de sus dos piezas por separado, «interacción» =
f(A+B) − f(A) − f(B) + f(base). Todo en el objetivo ln DPS + 0,5·ln(Vida+EE): ×1,25 = +25 %.
Los keystones y notables se suman sin pagar el camino ni el límite de 8 puntos de ascensión.
"""
from __future__ import annotations

import gzip
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / "phase3"


def x(v):
    return f"×{math.exp(v):.2f}"


def load_prices() -> dict:
    p = ROOT / "results" / "prices.json"
    if not p.exists():
        return {}
    d = json.loads(p.read_text())
    return {**d.get("uniques", {}), **d.get("lineage", {})}


def main() -> int:
    prices = load_prices()

    def price(name):
        v = prices.get(name)
        return "—" if v is None else f"{v:.1f}"

    if not (OUT / "raw.jsonl.gz").exists():
        print("sin resultados de la fase 3")
        return 0
    rows = [json.loads(l) for l in gzip.open(OUT / "raw.jsonl.gz", "rt")]
    ok = [r for r in rows if not r.get("error")]
    errs = [r for r in rows if r.get("error")]
    L = ["# Fase 3 — sinergias por pares", "",
         f"Bases: **{len(ok)}** builds de la fase 2 (las 2 mejores por ascensión en presupuesto medio y caro; errores: "
         f"{len(errs)}). Pares: único × keystone, único × notable de ascensión, keystone × notable de ascensión, linaje × "
         "único, linaje × keystone. «Ganancia» = el par frente a la base; «extra» = lo que añade el par sobre la mejor de "
         "sus piezas sueltas (sinergia que se puede aprovechar); «interacción» = f(A+B) − f(A) − f(B) + f(base). Medido "
         "en ln DPS + 0,5·ln(Vida+EE): ×1,25 = 25 % mejor. Los keystones y notables se suman sin pagar el camino ni el "
         "límite de puntos de ascensión: hay que comprobar que caben. Cualquier resultado enorme puede ser un fallo de "
         "PoB: revisar a mano.", ""]
    allc = []
    for r in ok:
        for p in r.get("topExtra") or []:
            allc.append((r, p))
    L += ["## Top 60 combos ocultos (por «extra» sobre la mejor pieza suelta)", "",
          "| Ascensión | Habilidad | Presup. | Par | Tipo | Extra | Ganancia | A sola | B sola | Precio A / B (div) |", "|---|---|---|---|---|---|---|---|---|---|"]
    for r, p in sorted(allc, key=lambda t: -t[1]["extra"])[:60]:
        L.append(f"| {r['ascendancy']} | {r['gem']} | {r['budget']} | {p['a']} + {p['b']} | {p['kind']} | {x(p['extra'])} | "
                 f"{x(p['gain'])} | {x(p.get('ga') or 0)} | {x(p.get('gb') or 0)} | {price(p['a'])} / {price(p['b'])} |")
    L += ["", "## Por build base: mejores mejoras sueltas y mejores combos", ""]
    for r in sorted(ok, key=lambda r: (r["ascendancy"], r["budget"], r["gem"])):
        L.append(f"### {r['ascendancy']} · {r['gem']} · {r['budget']} (DPS base {r.get('baseDPS', 0):,.0f})".replace(",", "."))
        s = r.get("topSingles") or []
        L.append("- Sueltas: " + "; ".join(f"{q['what']} {x(q['gain'])}" for q in s[:6]))
        c = r.get("topExtra") or []
        L.append("- Combos: " + ("; ".join(f"{q['a']} + {q['b']} {x(q['gain'])} (extra {x(q['extra'])})" for q in c[:6]) or "—"))
        L.append("")
    if errs:
        L.append("Errores: " + "; ".join(f"{r.get('ascendancy')} {r.get('gem')}: {str(r.get('error'))[:80]}" for r in errs[:10]))
    (OUT / "ranking.md").write_text("\n".join(L) + "\n")
    print(f"results/phase3/ranking.md: {len(ok)} bases")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
