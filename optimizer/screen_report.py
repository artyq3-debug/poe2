"""Informe de la fase 1: results/screen/raw.jsonl → ranking.md, ranking.csv y raw.jsonl.gz.

Uso:
    python3 -m optimizer.screen_report

Métricas (escenario: jefe pinnacle, equipo estándar, nivel 90):
  - DPS: CombinedDPS de la habilidad principal (+ DPS de minions).
  - DxD (daño × defensa): DPS × EHP total / 1e6.
Marca para revisar a mano las filas cuyo DPS es más de 5 veces la mediana de esa misma
habilidad en las demás clases de ascensión (posible bug de PoB o mecánica no soportada).
"""
from __future__ import annotations

import csv
import gzip
import json
import statistics
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# Habilidades que explotan cadáveres: PoB supone que siempre hay un cadáver de monstruo normal
# disponible. Con un jefe solo no los hay, así que su DPS en el escenario pinnacle es optimista.
CORPSE = {"Detonate Dead", "Detonate Living", "Corpse Cloud", "Ancient Gifts"}
OUT = ROOT / "results" / "screen"


def load() -> tuple[list[dict], int]:
    rows, nodmg, errors = [], set(), Counter()
    for line in (OUT / "raw.jsonl").read_text().splitlines():
        r = json.loads(line)
        if r.get("error"):
            if r["error"] == "sin daño":
                nodmg.add(r["gem"])
            else:
                errors[str(r["error"])[:160]] += 1
            continue
        r["DxD"] = r["DPS"] * (r.get("TotalEHP") or 0) / 1e6
        if len(r.get("ascNodes") or []) <= 1:
            # PoB 0.26 no trae nodos para esta ascensión (p. ej. Abyssal Lich): sería la clase sin ascensión.
            continue
        rows.append(r)
    with_dmg = {r["gem"] for r in rows}
    (OUT / "sin_dano.json").write_text(json.dumps(sorted(nodmg - with_dmg), ensure_ascii=False, indent=1))
    for e, n in errors.most_common(20):
        print(f"ERROR ×{n}: {e}")
    return rows, len(nodmg - with_dmg)


def load_conditioned() -> dict:
    # Habilidades con condición de uso, gloria o consumo de cargas (según los datos de PoB): su DPS
    # puede suponer que se usan sin parar. Lista generada desde PoB en results/screen/condicionadas.json.
    p = OUT / "condicionadas.json"
    return json.loads(p.read_text()) if p.exists() else {}


def flag_outliers(rows: list[dict]) -> None:
    cond = load_conditioned()
    for r in rows:
        r["condicion"] = cond.get(r["gem"], "")
    # EHP: más de 5× la mediana global → no fiable (p. ej. Blood Mage da un EHP fijo de ~208.000).
    ehp_med = statistics.median(r.get("TotalEHP") or 0 for r in rows) if rows else 0
    for r in rows:
        r["ehpRaro"] = bool(ehp_med and (r.get("TotalEHP") or 0) > 5 * ehp_med)
    by_gem = defaultdict(list)
    for r in rows:
        by_gem[r["gem"]].append(r["DPS"])
    for r in rows:
        vals = by_gem[r["gem"]]
        med = statistics.median(vals) if len(vals) >= 5 else None
        r["revisar"] = bool(med and r["DPS"] > 5 * med)
        # Ventaja de la ascensión: DPS frente a la mediana de la misma habilidad en todas las ascensiones.
        # >1 = esta ascensión saca más de esa habilidad que la media; es la pista de sinergias ocultas.
        allmed = statistics.median(vals)
        r["ventaja"] = r["DPS"] / allmed if allmed > 0 else 0.0


def fmt(x: float) -> str:
    return f"{x:,.0f}".replace(",", ".")


def table(rows: list[dict], cols: list[tuple[str, str]]) -> list[str]:
    for r in rows:
        r["ventajaTxt"] = f"{r.get('ventaja', 0):.2f}".replace(".", ",")
    out = ["| " + " | ".join(h for h, _ in cols) + " |", "|" + "---|" * len(cols)]
    for r in rows:
        cells = []
        for _, k in cols:
            v = r.get(k)
            if k == "supports":
                v = ", ".join(v or [])
            elif k == "revisar":
                v = ("⚠" if v else "") + (" EHP?" if r.get("ehpRaro") else "") + (" cond." if r.get("condicion") else "")
            elif isinstance(v, float):
                v = fmt(v)
            cells.append(str(v))
        out.append("| " + " | ".join(cells) + " |")
    return out


def main() -> int:
    rows, nodmg = load()
    flag_outliers(rows)
    catalog = json.loads((OUT / "catalogo.json").read_text())
    n_jobs = len(catalog["skills"]) * len(catalog["classes"])
    if (OUT / "concedidas.json").exists():
        n_jobs += len(json.loads((OUT / "concedidas.json").read_text()))
    from optimizer.screen import done_from_raw
    done = len(done_from_raw(OUT / "raw.jsonl"))
    by_asc = defaultdict(list)
    for r in rows:
        by_asc[r["ascendancy"]].append(r)

    md = ["# Fase 1 — cribado: clase de ascensión × habilidad principal", "",
          f"Trabajos hechos: **{done} de {n_jobs}** (clase × habilidad; cada uno da una fila por ascensión). "
          f"Filas con daño: {len(rows)}. Habilidades sin daño propio (auras, buffs, etc.): {nodmg} (lista en sin_dano.json).", "",
          "**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), "
          "5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, "
          "equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida "
          "y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), "
          "sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. "
          "Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). "
          "Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.", "",
          "⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). "
          "EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). "
          "cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS "
          "como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es "
          "mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. "
          "Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.", ""]

    top = sorted((r for r in rows if r["gem"] not in CORPSE), key=lambda r: r["DPS"], reverse=True)[:40]
    md += ["## Top 40 global por DPS (sin habilidades de cadáver)", "",
           "Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre "
           "hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.", ""]
    md += table(top, [("Ascensión", "ascendancy"), ("Habilidad", "gem"), ("DPS", "DPS"), ("EHP", "TotalEHP"),
                      ("Vida", "Life"), ("ES", "EnergyShield"), ("Arma", "weapon"), ("Soportes", "supports"),
                      ("", "revisar")])
    corpse = sorted((r for r in rows if r["gem"] in CORPSE), key=lambda r: r["DPS"], reverse=True)[:10]
    md += ["", "## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)", ""]
    md += table(corpse, [("Ascensión", "ascendancy"), ("Habilidad", "gem"), ("DPS", "DPS"), ("EHP", "TotalEHP"),
                         ("Soportes", "supports"), ("", "revisar")])
    top = sorted((r for r in rows if not r["ehpRaro"] and r["gem"] not in CORPSE), key=lambda r: r["DxD"], reverse=True)[:40]
    md += ["", "## Top 40 global por daño × defensa (DPS × EHP / 10⁶)", "",
           "Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.", ""]
    md += table(top, [("Ascensión", "ascendancy"), ("Habilidad", "gem"), ("DxD", "DxD"), ("DPS", "DPS"),
                      ("EHP", "TotalEHP"), ("", "revisar")])

    md += ["", "## Resumen por clase de ascensión", "",
           "| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |",
           "|---|---|---|---|---|---|---|---|"]
    for asc in sorted(by_asc, key=lambda a: -max(r["DPS"] for r in by_asc[a])):
        rs = by_asc[asc]
        a = max(rs, key=lambda r: r["DPS"])
        b = max((r for r in rs if not r["ehpRaro"]), key=lambda r: r["DxD"], default=None)
        c = max((r for r in rs if r["gem"] not in CORPSE), key=lambda r: r["DPS"])
        bd = (fmt(b["DxD"]), b["gem"]) if b else ("— (EHP no fiable)", "")
        md.append(f"| {asc} | {len(rs)} | {fmt(a['DPS'])} | {a['gem']} | {fmt(c['DPS'])} | {c['gem']} | {bd[0]} | {bd[1]} |")

    md += ["", "## Dónde rinde más cada habilidad (ventaja de la ascensión)", "",
           "Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas "
           "habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión "
           "con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la "
           "ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.", ""]
    adv = sorted((r for r in rows if r["DPS"] >= 10000 and not r["revisar"]), key=lambda r: r["ventaja"], reverse=True)[:40]
    md += table(adv, [("Ascensión", "ascendancy"), ("Habilidad", "gem"), ("Ventaja", "ventajaTxt"), ("DPS", "DPS"),
                      ("EHP", "TotalEHP"), ("Soportes", "supports")])
    md += ["", "## Top 10 por clase de ascensión (por DPS)", ""]
    for asc in sorted(by_asc):
        md += [f"### {asc}", ""]
        md += table(sorted(by_asc[asc], key=lambda r: r["DPS"], reverse=True)[:10],
                    [("Habilidad", "gem"), ("DPS", "DPS"), ("Ventaja", "ventajaTxt"), ("EHP", "TotalEHP"), ("DxD", "DxD"),
                     ("Soportes", "supports"), ("", "revisar")])
        md.append("")
    (OUT / "ranking.md").write_text("\n".join(md) + "\n")

    keys = ["ascendancy", "class", "gem", "tags", "weapon", "DPS", "TotalEHP", "DxD", "Life", "EnergyShield",
            "Armour", "Evasion", "TotalDPS", "TotalDot", "MinionDPS", "ventaja", "revisar", "supports"]
    with open(OUT / "ranking.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(keys)
        for r in sorted(rows, key=lambda r: r["DPS"], reverse=True):
            w.writerow([";".join(r[k]) if k == "supports" else r.get(k) for k in keys])
    with gzip.open(OUT / "raw.jsonl.gz", "wt") as f:
        f.write((OUT / "raw.jsonl").read_text())
    print(f"{done}/{n_jobs} trabajos, {len(rows)} filas → {OUT / 'ranking.md'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
