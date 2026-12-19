"""Pasos 4 y 5: agregado por clase de ascensión → results/ranking.csv, ranking.md, frontera.png.

Métricas por ascensión (mediana y percentil 75 de las builds de esa ascensión):
  * DPS          — FullDPS de PoB (o DPS combinado si la build no marca Full DPS)
  * EHP          — TotalEHP de PoB
  * DPS×EHP      — media geométrica de DPS y EHP, cada uno normalizado por la mediana
                   global (1,0 = build "típica" del conjunto)
  * DPS/precio   — solo builds con precio > 0 (coste = únicos equipados, ver prices.py)
Ascensiones con menos de --min-n builds se marcan como muestra pequeña.

Uso:
    python3 -m ranking.aggregate [--raw results/raw.jsonl] [--config reset] [--min-n 10]
"""
from __future__ import annotations

import argparse
import csv
import json
import math
import statistics
from collections import defaultdict
from pathlib import Path

from . import prices

ROOT = Path(__file__).resolve().parent.parent


def pct(values: list[float], q: float) -> float:
    """Percentil con interpolación lineal (q en 0..1)."""
    if not values:
        return float("nan")
    v = sorted(values)
    k = (len(v) - 1) * q
    lo, hi = math.floor(k), math.ceil(k)
    return v[lo] + (v[hi] - v[lo]) * (k - lo)


def load(raw: Path, config: str) -> list[dict]:
    rows = [json.loads(l) for l in raw.read_text().splitlines() if l.strip()]
    return [r for r in rows if r.get("config") == config and "error" not in r
            and r.get("ascendancy") not in (None, "None") and (r.get("DPS") or 0) > 0]


def add_prices(rows: list[dict]) -> str | None:
    if not prices.PRICES.exists():
        return None
    table = json.loads(prices.PRICES.read_text())
    for r in rows:
        p = ROOT / r["file"]
        if p.exists():
            r.update(prices.price_build(p.read_text(), table))
    return table.get("unit")


def aggregate(rows: list[dict], min_n: int) -> list[dict]:
    med_dps = statistics.median(r["DPS"] for r in rows)
    med_ehp = statistics.median(r["TotalEHP"] for r in rows)
    for r in rows:
        r["score"] = math.sqrt((r["DPS"] / med_dps) * (r["TotalEHP"] / med_ehp))
        r["dpsPerPrice"] = r["DPS"] / r["price"] if r.get("price") else None
    by = defaultdict(list)
    for r in rows:
        by[r["ascendancy"]].append(r)
    table = []
    for asc, rs in by.items():
        col = lambda k: [r[k] for r in rs if r.get(k) is not None]
        dpp = col("dpsPerPrice")
        skills = defaultdict(int)
        for r in rs:
            skills[r.get("mainSkill") or "?"] += 1
        table.append({
            "ascendancy": asc, "class": rs[0].get("class"), "n": len(rs),
            "small_sample": len(rs) < min_n,
            "dps_median": statistics.median(col("DPS")), "dps_p75": pct(col("DPS"), .75),
            "ehp_median": statistics.median(col("TotalEHP")), "ehp_p75": pct(col("TotalEHP"), .75),
            "score_median": statistics.median(col("score")), "score_p75": pct(col("score"), .75),
            "dps_per_price_median": statistics.median(dpp) if dpp else None,
            "dps_per_price_n": len(dpp),
            "top_skills": ", ".join(f"{s} ({c})" for s, c in sorted(skills.items(), key=lambda x: -x[1])[:3]),
        })
    return sorted(table, key=lambda t: -t["score_median"])


def fmt(x, nd=0):
    if x is None or (isinstance(x, float) and math.isnan(x)):
        return "—"
    return f"{x:,.{nd}f}".replace(",", " ")


def write_outputs(table: list[dict], out: Path, unit: str | None, config: str, n_rows: int) -> None:
    out.mkdir(parents=True, exist_ok=True)
    with (out / "ranking.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(table[0].keys()))
        w.writeheader()
        w.writerows(table)
    lines = [
        f"# Ranking de clases de ascensión ({n_rows} builds, config `{config}`)", "",
        "Ordenado por la mediana de DPS×EHP (1,00 = build típica del conjunto). "
        "⚠ = muestra pequeña.", "",
        f"| # | Ascensión | n | DPS mediana | DPS p75 | EHP mediana | DPS×EHP mediana | DPS×EHP p75 "
        f"| DPS/precio ({unit or 'sin precios'}) | Habilidades más usadas |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    for i, t in enumerate(table, 1):
        lines.append(
            f"| {i} | {t['ascendancy']}{' ⚠' if t['small_sample'] else ''} | {t['n']} | {fmt(t['dps_median'])} "
            f"| {fmt(t['dps_p75'])} | {fmt(t['ehp_median'])} | {fmt(t['score_median'], 2)} "
            f"| {fmt(t['score_p75'], 2)} | {fmt(t['dps_per_price_median'], 1)} | {t['top_skills']} |")
    (out / "ranking.md").write_text("\n".join(lines) + "\n")
    plot(table, out / "frontera.png")


def plot(table: list[dict], path: Path) -> None:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    ink, ink2, color = "#191919", "#666666", "#257de0"
    fig, ax = plt.subplots(figsize=(9, 6.5), dpi=150)
    xs = [t["ehp_median"] for t in table]
    ys = [t["dps_median"] for t in table]
    ax.scatter(xs, ys, s=60, color=color, edgecolor="white", linewidth=2, zorder=3)
    labels = defaultdict(list)  # puntos casi coincidentes comparten una sola etiqueta
    for t, x, y in zip(table, xs, ys):
        labels[(round(math.log10(x), 3), round(math.log10(y), 3))].append(
            (x, y, f"{t['ascendancy']}{' ⚠' if t['small_sample'] else ''} (n={t['n']})"))
    for pts in labels.values():
        ax.annotate("\n".join(p[2] for p in pts), pts[0][:2], xytext=(6, 4),
                    textcoords="offset points", fontsize=8, color=ink, va="bottom")
    # frontera de Pareto: ninguna otra ascensión la supera a la vez en DPS y EHP
    front = sorted((t for t in table if not any(
        o["dps_median"] >= t["dps_median"] and o["ehp_median"] >= t["ehp_median"] and o is not t
        and (o["dps_median"] > t["dps_median"] or o["ehp_median"] > t["ehp_median"]) for o in table)),
        key=lambda t: t["ehp_median"])
    if len({(t["ehp_median"], t["dps_median"]) for t in front}) > 1:
        ax.plot([t["ehp_median"] for t in front], [t["dps_median"] for t in front],
                color=ink2, linewidth=1.5, linestyle="--", zorder=2, label="Frontera daño/defensa")
        ax.legend(frameon=False, fontsize=8, labelcolor=ink2)
    ax.set_xscale("log"); ax.set_yscale("log")
    from matplotlib.ticker import FuncFormatter
    human = FuncFormatter(lambda v, _: f"{v/1e6:g} M" if v >= 1e6 else f"{v/1e3:g} k" if v >= 1e3 else f"{v:g}")
    for axis in (ax.xaxis, ax.yaxis):
        axis.set_major_formatter(human); axis.set_minor_formatter(human)
    ax.set_xlabel("EHP (mediana)", color=ink2); ax.set_ylabel("DPS (mediana, jefe pinnacle)", color=ink2)
    ax.set_title("Daño frente a defensa por clase de ascensión", color=ink, loc="left")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    for s in ("left", "bottom"):
        ax.spines[s].set_color("#cccccc")
    ax.tick_params(which="both", colors=ink2, labelsize=8)
    ax.grid(True, which="major", color="#eeeeee", linewidth=0.8, zorder=0)
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--raw", default=str(ROOT / "results" / "raw.jsonl"))
    ap.add_argument("--out", default=str(ROOT / "results"))
    ap.add_argument("--config", default="reset")
    ap.add_argument("--min-n", type=int, default=10)
    args = ap.parse_args(argv)
    rows = load(Path(args.raw), args.config)
    if not rows:
        print("No hay builds evaluadas válidas.")
        return 1
    unit = add_prices(rows)
    table = aggregate(rows, args.min_n)
    write_outputs(table, Path(args.out), unit, args.config, len(rows))
    print(f"{len(table)} ascensiones, {len(rows)} builds → {args.out}/ranking.md")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
