"""Clasificación final (fase 5): por presupuesto (0–10, 10–50, 50+ div), cuatro listas con lo mejor de las
tres pasadas (results/final, final_area, final_tank): daño a un objetivo, daño de área, daño con defensa e inmortal.
Una fila por (ascensión, habilidad): su mejor variante para cada lista.

Uso: python3 -m optimizer.final_report  → results/final/ranking.md y ranking.csv
"""
from __future__ import annotations

import csv
import gzip
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / "final"
BUDGET_NAME = {"barato": "0–10 div", "medio": "10–50 div", "caro": "más de 50 div"}
MIN_DPS = 100_000   # para la lista «inmortal»
N = 40
MIN_HIT = 5900      # golpe máximo mínimo del peor tipo en las listas de daño (objetivo de la búsqueda: 6.000)
DEF_HIT = {"barato": 9000, "medio": 12000, "caro": 15000}   # mínimo en «daño con defensa»


# Partes que solo existen gastando un tipo de carga: si la build no genera esa carga, ese daño no sale nunca.
NEEDS_CHARGE = {("Oil Barrage", "Empowered"): "usePowerCharges", ("Explosive Spear", "Frenzy-Charged"): "useFrenzyCharges",
                ("Storm Lance", "Frenzy-Charged"): "useFrenzyCharges"}


def has_charge(r):
    need = NEEDS_CHARGE.get((r["gem"], (r.get("variant") or {}).get("label")))
    return not need or bool((r.get("config") or {}).get(need))


def load():
    from optimizer.phase2_report import boss_factor
    from optimizer.realistic import map_clear
    rows = []
    for tag, d in (("un objetivo", "final"), ("área", "final_area"), ("defensa", "final_tank"),
                   ("un objetivo", "rest_single"), ("área", "rest_area"),
                   ("un objetivo", "fill_single"), ("área", "fill_area"), ("defensa", "fill_defense")):
        path = OUT.parent / d / "raw.jsonl.gz"
        if path.exists():
            for l in gzip.open(path, "rt"):
                r = json.loads(l)
                r["pass"] = tag
                rows.append(r)
    rows = [r for r in rows if not r.get("error") and r.get("DPS") and r.get("resOK") and r.get("reqOK") and r.get("costOK")
            and not r.get("overBudget") and not r.get("illegal")
            # Quedarse sin maná (o vida) antes de 5 s no es una build: Flame Breath salía primera en área vaciándose en 1 s.
            and (r.get("manaSecs") is None or r["manaSecs"] >= 5) and has_charge(r)]
    for r in rows:
        # DPS contra jefe: uso real de Gloria / cadáveres / lluvia / aturdimiento (escenario medio)
        f, kind = boss_factor(r)
        r["pobDPS"], r["DPS"], r["kind"] = r["DPS"], r["DPS"] * f, kind
        r["clear"] = map_clear(dict(r, DPS=r["pobDPS"]), f)   # segundos en limpiar un grupo de mapa
        fz = r.get("forced") or {}
        names = [i["name"] for i in fz.get("items") or []] + list(fz.get("nodes") or [])
        r["combo"] = " + ".join(names) if names else None
    return [r for r in rows if r["DPS"] > 0]


def worst_hit(r):
    """El golpe más grande que aguantas del tipo de daño que peor llevas (físico, elementos, caos).
    Más robusto que el EHP de PoB, que se dispara con «parte de la pérdida de vida se previene»."""
    hits = [r.get(k) for k in ("PhysMaxHit", "FireMaxHit", "ColdMaxHit", "LightningMaxHit", "ChaosMaxHit")]
    hits = [h for h in hits if h]
    return min(hits) if hits else (r.get("TotalEHP") or 0) / 4


def best_per_pair(rows, score):
    best = {}
    for r in rows:
        k = (r["ascendancy"], r["gem"])
        if k not in best or score(r) > score(best[k]):
            best[k] = r
    return sorted(best.values(), key=lambda r: -score(r))


def fmt(x):
    return f"{x/1e6:.2f} M" if x >= 1e6 else f"{x/1e3:.0f} k"


def part(r):
    """Parte de la habilidad que se ha medido, si tiene varias (Sandblast → Sand Disk)."""
    v = r.get("variant") or {}
    lab = v.get("label")
    return f" ({lab})" if lab and lab not in ("Base", r["gem"]) else ""


def sustain(r):
    s = r.get("manaSecs")
    return "—" if s is None else "sin límite" if s >= 60 else f"{s:.0f} s"


def lists_for(b):
    return {
        "Un objetivo (jefes)": lambda r: r["DPS"] if worst_hit(r) >= MIN_HIT else -1,
        "Área (limpiar mapas)": lambda r: 1 / r["clear"] if worst_hit(r) >= MIN_HIT else -1,
        f"Daño con defensa (aguanta golpes de {DEF_HIT[b] // 1000} k o más)":
            lambda r: r["DPS"] if worst_hit(r) >= DEF_HIT[b] else -1,
        "Inmortal (golpe máximo, DPS ≥ 100 k)": lambda r: worst_hit(r) if r["DPS"] >= MIN_DPS else -1,
    }


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    rows = load()
    md = ["# Clasificación final: builds reconstruidas alrededor de sus combos", "",
          "Cada fila es la mejor variante de esa ascensión y habilidad para esa lista, de cualquiera de las tres pasadas.",
          "Golpe = el golpe más grande que aguanta del tipo de daño que peor lleva; en las listas de daño se exigen 6 k.",
          "Limpiar grupo = segundos en matar 25 enemigos normales y un raro de mapa cargado (vida estimada), según enemigos por golpe, "
          "velocidad y daño; el daño que sobra no cuenta. Es una estimación para comparar.",
          "DPS = DPS contra jefe: en habilidades de Gloria, cadáveres, Rain of Arrows, Arohongui's Bloodmoon o que salen tras aturdir se aplica "
          "su uso real (escenario medio, `optimizer/realistic.py`); entre paréntesis, lo que da PoB.",
          "Recurso = segundos atacando sin parar hasta quedarse sin maná (o vida, si el coste es en vida), contando regeneración, robo y un frasco.",
          "Solo builds con resistencias elementales al 75 % y que caben en su presupuesto (margen 10 %). Precio = únicos + raros (orientativo) + soportes de linaje.", ""]
    out_csv = []
    for b in ("barato", "medio", "caro"):
        rb = [r for r in rows if r["budget"] == b]
        md += [f"## Presupuesto {BUDGET_NAME[b]} ({len(rb)} builds)", ""]
        for title, score in lists_for(b).items():
            top = [r for r in best_per_pair(rb, score) if score(r) > 0][:N]
            md += [f"### {title}", "", "| # | Ascensión | Habilidad | DPS | Limpiar grupo | Vida+EE | EHP | Golpe máx. (peor tipo) | Precio | Combo | Pasada | Recurso | Únicos |",
                   "|---|---|---|---|---|---|---|---|---|---|---|---|---|"]
            for i, r in enumerate(top, 1):
                uniq = ", ".join(sorted(set((r.get("uniques") or {}).values())))
                if r.get("unpriced"):
                    uniq += f' (sin precio conocido: {", ".join(r["unpriced"])})'
                cond = f' ({r["kind"]}; PoB {fmt(r["pobDPS"])})' if r.get("kind") else ""
                md.append(f'| {i} | {r["ascendancy"]} | {r["gem"]}{part(r)} | {fmt(r["DPS"])}{cond} | {r["clear"]:.1f} s | '
                          f'{round((r.get("Life") or 0) + (r.get("EnergyShield") or 0))} | {fmt(r.get("TotalEHP") or 0)} | '
                          f'{fmt(worst_hit(r)) if any(r.get(k) for k in ("PhysMaxHit", "ChaosMaxHit")) else "—"} | '
                          f'{r.get("price", 0):.1f} | {r.get("combo") or "—"} | {r["pass"]} | {sustain(r)} | {uniq} |')
                out_csv.append({"presupuesto": BUDGET_NAME[b], "lista": title, "puesto": i, "ascension": r["ascendancy"],
                                 "habilidad": r["gem"], "parte": (r.get("variant") or {}).get("label") or "", "recurso_s": round(r.get("manaSecs") or 0), "DPS": round(r["DPS"]), "segundos_grupo": round(r["clear"], 2), "golpe": round(worst_hit(r)), "EHP": round(r.get("TotalEHP") or 0),
                                 "vida_ee": round((r.get("Life") or 0) + (r.get("EnergyShield") or 0)),
                                 "precio": round(r.get("price", 0), 2), "combo": r.get("combo") or "", "pasada": r["pass"],
                                 "unicos": uniq})
            md.append("")
    (OUT / "ranking.md").write_text("\n".join(md))
    with open(OUT / "ranking.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(out_csv[0].keys()) if out_csv else ["vacío"])
        w.writeheader()
        w.writerows(out_csv)
    print(f"{len(rows)} builds válidas → results/final/ranking.md")


if __name__ == "__main__":
    main()
