"""Informe de la fase 2 → results/phase2/ranking.md y ranking.csv.

Métricas por build (una por ascensión × habilidad × presupuesto):
  * DPS jefe: DPS de PoB con el equipo optimizado × el factor de uso real de la habilidad
    (Gloria, cadáveres, lluvia; optimizer/realistic.py, escenario medio, medido en el cribado).
  * Mapeo (índice aproximado): DPS × cobertura. Cobertura = (radio / 1,8 m)² si la habilidad es de
    área, o nº de proyectiles × (1 + perforaciones + encadenamientos) / 3 si es de proyectiles
    (la mayor de las dos, con tope 4); 1 para un solo objetivo. Solo sirve para comparar.
  * Salud ef. (EHP de PoB), daño × defensa (DPS jefe × EHP / 10⁶) y DPS jefe por divine.
"""
from __future__ import annotations

import csv
import gzip
import json
from collections import defaultdict
from pathlib import Path

from optimizer.details import row_key
from optimizer.realistic import adjust
from optimizer.screen import OUT as SCREEN_OUT

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / __import__("os").environ.get("P2_DIR", "phase2")


def fmt(v):
    return "—" if v is None else f"{v:,.0f}".replace(",", ".")


def ratios() -> dict:
    p = SCREEN_OUT / "details.jsonl.gz"
    out = {}
    if p.exists():
        for l in gzip.open(p, "rt"):
            d = json.loads(l)
            if not d.get("error"):
                a = adjust(d)
                if a["kind"]:
                    out[(d["ascendancy"], d["gem"])] = (a["ratio"], a["kind"])
    return out


def boss_factor(r: dict, rat: dict | None = None) -> tuple[float, str | None]:
    """Uso real contra un jefe con la cadencia de ESTA build; sin detalle, el medido en el cribado."""
    if r.get("detail"):
        a = adjust(dict(r["detail"], part=(r.get("variant") or {}).get("label")))
        return (a["ratio"], a["kind"]) if a["kind"] else (1.0, None)
    return (rat or {}).get((r["ascendancy"], r["gem"]), (1.0, None))


def coverage(r: dict, tags: str) -> float:
    if r.get("targets"):
        return r["targets"]
    cov = 1.0
    if "AoE" in tags and r.get("AreaOfEffectRadius"):
        cov = max(cov, (r["AreaOfEffectRadius"] / 18) ** 2)
    if "Projectile" in tags and r.get("ProjectileCount"):
        cov = max(cov, r["ProjectileCount"] * (1 + (r.get("PierceCount") or 0) + (r.get("ChainMax") or 0)) / 3)
    return min(cov, 4.0)


def main() -> int:
    rows = [json.loads(l) for l in gzip.open(OUT / "raw.jsonl.gz", "rt")]
    ok = [r for r in rows if not r.get("error") and r.get("DPS")]
    cat = json.loads((SCREEN_OUT / "catalogo.json").read_text())
    tags = {s["name"]: s.get("tags") or "" for s in cat["skills"]}
    rat = ratios()
    for r in ok:
        f, kind = boss_factor(r, rat)
        r["boss"] = r["DPS"] * f
        r["kind"] = kind
        r["map"] = r["DPS"] * coverage(r, tags.get(r["gem"], ""))
        r["dxd"] = r["boss"] * (r.get("TotalEHP") or 0) / 1e6
        r["perDiv"] = r["boss"] / max(r.get("price") or 0, 0.1)
        r["main"] = ", ".join(s for s in r.get("groupSkills", []) if s != r["gem"])
    errs = [r for r in rows if r.get("error")]
    L = ["# Fase 2 — búsqueda profunda con equipo realista", "",
         f"Builds: **{len(ok)}** (errores: {len(errs)}). Presupuestos: barato 0–10 div (mods de tier 4), medio 10–50 div "
         "(tier 2), caro más de 50 div (tier 1); soportes de linaje con precio de poe.ninja. Raros con mods reales de cada base "
         "(3 prefijos + 3 sufijos), joyas raras y únicas en los huecos del árbol, mano secundaria, Espíritu (persistentes y "
         "Blasphemy + maldición), resistencias elementales al 75 % y requisitos de atributos obligatorios; únicos con "
         "precio de poe.ninja, soportes, árbol y ascensión re-optimizados. Heurístico: búsqueda por coordenadas, no "
         "exhaustiva. «DPS jefe» aplica el uso real de Gloria/cadáveres/lluvia/aturdimiento (escenario medio). "
         "«Mapeo» es un índice aproximado (DPS × cobertura del área o de los proyectiles).", ""]
    hdr = "| Ascensión | Habilidad | Presup. | DPS jefe | Mapeo | EHP | DxD | Precio (div) | Únicos | Soportes |\n|---|---|---|---|---|---|---|---|---|---|"

    def line(r):
        u = ", ".join(sorted(set((r.get("uniques") or {}).values()))) or "—"
        extra = f" (+{r['main']})" if r["main"] else ""
        flag = f" ⚠{r['kind']}" if r["kind"] else ""
        return (f"| {r['ascendancy']} | {r['gem']}{extra}{flag} | {r['budget']} | {fmt(r['boss'])} | {fmt(r['map'])} | "
                f"{fmt(r.get('TotalEHP'))} | {fmt(r['dxd'])} | {r.get('price', 0):.1f} | {u} | {', '.join(r.get('supports', []))} |")

    for b in ("barato", "medio", "caro"):
        sub = [r for r in ok if r["budget"] == b]
        for title, key in (("DPS contra jefe", "boss"), ("mapeo", "map"), ("daño × defensa", "dxd")):
            L += [f"## {b.capitalize()} — top 25 por {title}", "", hdr]
            L += [line(r) for r in sorted(sub, key=lambda r: -r[key])[:25]]
            L.append("")
    L += ["## Mejor build por ascensión (presupuesto medio, por daño × defensa)", "", hdr]
    best = {}
    for r in sorted((r for r in ok if r["budget"] == "medio"), key=lambda r: -r["dxd"]):
        best.setdefault(r["ascendancy"], r)
    L += [line(r) for r in sorted(best.values(), key=lambda r: -r["dxd"])]
    if errs:
        L += ["", f"Errores ({len(errs)}): " + "; ".join(f"{r.get('ascendancy')} {r.get('gem')} {r.get('budget')}: {str(r.get('error'))[:80]}" for r in errs[:15])]
    (OUT / "ranking.md").write_text("\n".join(L) + "\n")
    with open(OUT / "ranking.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["ascendancy", "gem", "budget", "boss_dps", "pob_dps", "map_index", "ehp", "life", "es", "dxd", "price_div",
                    "uniques", "supports", "group_skills", "res_ok", "req_ok"])
        for r in sorted(ok, key=lambda r: -r["boss"]):
            w.writerow([r["ascendancy"], r["gem"], r["budget"], round(r["boss"]), round(r["DPS"]), round(r["map"]),
                        round(r.get("TotalEHP") or 0), r.get("Life"), r.get("EnergyShield"), round(r["dxd"]),
                        round(r.get("price") or 0, 2), "; ".join(sorted(set((r.get("uniques") or {}).values()))),
                        "; ".join(r.get("supports", [])), "; ".join(r.get("groupSkills", [])), r.get("resOK"), r.get("reqOK")])
    print(f"{OUT}/ranking.md: {len(ok)} builds")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
