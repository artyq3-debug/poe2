"""Informe visual de la fase 2 (mismo estilo que el del cribado) → results/phase2/index.html.

Columnas extra: presupuesto, precio (divines: únicos de poe.ninja + estimación de los raros) y
únicos equipados. Filtro por presupuesto. «DPS jefe» = DPS de la build × factor de uso real
(Gloria, cadáveres, lluvia) medido en el cribado.
"""
from __future__ import annotations

import gzip
import json
from pathlib import Path

from optimizer.phase2_report import coverage, ratios
from optimizer.screen import OUT as SCREEN_OUT
from optimizer.screen_html import TEMPLATE, WEB

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / __import__("os").environ.get("P2_DIR", "phase2")


def main() -> int:
    rows = [json.loads(l) for l in gzip.open(OUT / "raw.jsonl.gz", "rt")]
    rows = [r for r in rows if not r.get("error") and r.get("DPS")]
    assets = json.loads((WEB / "assets.json").read_text())
    icons = json.loads((WEB / "icons.json").read_text())
    nodes_all = assets["nodes"]
    gems = assets["gems"]
    supp_color = {g["name"]: g.get("color") for g in gems.values() if g.get("support")}
    cat = json.loads((SCREEN_OUT / "catalogo.json").read_text())
    tags = {s["name"]: s.get("tags") or "" for s in cat["skills"]}
    rat = ratios()
    out = []
    for r in rows:
        f, kind = rat.get((r["ascendancy"], r["gem"]), (1.0, None))
        t = tags.get(r["gem"], "")
        tree = [str(x) for x in r.get("tree", [])]
        asc = [str(x) for x in r.get("ascNodes", [])]
        out.append({
            "a": r["ascendancy"], "c": r.get("class"), "s": r["gem"], "i": gems.get(r.get("gemId"), {}).get("icon"),
            "dps": round(r["DPS"]), "boss": round(r["DPS"] * f), "bossLo": None, "bossHi": None, "kind": kind,
            "note": f"factor de uso real {f:.2f} (medido en el cribado)" if kind else "",
            "life": r.get("Life"), "es": r.get("EnergyShield"), "ehp": round(r.get("TotalEHP") or 0), "ehpNote": None,
            "w": (r.get("items") or {}).get("Weapon 1", {}).get("base"),
            "sup": [[n, supp_color.get(n)] for n in r.get("supports", [])],
            "ks": [x for x in tree if nodes_all.get(x, {}).get("type") == "Keystone"],
            "an": [x for x in asc if nodes_all.get(x, {}).get("type") == "Notable"],
            "nn": [x for x in tree if nodes_all.get(x, {}).get("type") == "Notable"],
            "speed": r.get("Speed"), "crit": r.get("CritChance"), "cm": None, "hitc": None,
            "proj": r.get("ProjectileCount"), "rad": r.get("AreaOfEffectRadius"), "types": {}, "dot": {}, "hit": None,
            "aoe": "AoE" in t, "projT": "Projectile" in t, "minion": "Minion" in t, "tags": t, "cond": None,
            "granted": None, "corpse": "Detonate Dead" in r["gem"],
            "budget": r.get("budget"), "price": round(r.get("price") or 0, 1),
            "uniq": sorted(set((r.get("uniques") or {}).values())),
            "extra": [s for s in r.get("groupSkills", []) if s != r["gem"]],
            "map": round(r["DPS"] * coverage(r, t)),
        })
    used = {x for r in out for k in ("ks", "an", "nn") for x in r[k]}
    nodes = {k: {"dn": v["dn"], "type": v["type"], "icon": v.get("icon"), "asc": v.get("asc"), "sd": v.get("sd")}
             for k, v in nodes_all.items() if k in used}
    html = TEMPLATE
    rep = [
        ("<title>PoE2 · Cribado de builds</title>", "<title>PoE2 · Fase 2: builds con equipo</title>"),
        ("Cribado fase 1 · ascensión × habilidad", "Fase 2 · builds con equipo realista por presupuesto"),
        ("Ranking interactivo de builds de Path of Exile 2", "Ranking interactivo de builds completas de Path of Exile 2 con equipo por presupuesto"),
        ('<label>Tipo <select id="fType">',
         '<label>Presupuesto <select id="fBud"><option value="">Todos</option><option>barato</option><option>medio</option>'
         '<option>caro</option></select></label>\n<label>Tipo <select id="fType">'),
        ('<th>Keystones y ascensión</th>', '<th class="num" data-k="map">Mapeo</th><th class="num" data-k="price">Precio (div)</th><th>Únicos</th><th>Keystones y ascensión</th>'),
        ("<td><div class=\"nodes\">", "<td class=\"num\">${fmt(r.map)}</td><td class=\"num\">${r.price}</td>"
         "<td><div class=\"sup\">${r.uniq.map(u=>`<span style=\"border-left:3px solid #c08a3e\">${esc(u)}</span>`).join('')}</div></td>"
         "<td><div class=\"nodes\">"),
        ("const corpse=document.getElementById('fCorpse').checked", "const bud=document.getElementById('fBud').value,corpse=document.getElementById('fCorpse').checked"),
        ("view=ROWS.filter(r=>(!a||r.a===a)", "view=ROWS.filter(r=>(!bud||r.budget===bud)&&(!a||r.a===a)"),
        ("['fAsc','fSkill','fType','fCorpse','fBest']", "['fAsc','fBud','fSkill','fType','fCorpse','fBest']"),
        ("${esc(r.w||'')}${r.granted?' · nodo '+esc(r.granted):''}", "${esc(r.budget)} · ${esc(r.w||'')}${r.extra.length?' · + '+esc(r.extra.join(', ')):''}"),
    ]
    for a, b in rep:
        assert a in html, a
        html = html.replace(a, b)
    summary = (f"{len(out)} builds (ascensión × habilidad × presupuesto) con equipo raro de mods reales, únicos con precio de "
               "poe.ninja, resistencias al 75 %, soportes (los de linaje con su precio de poe.ninja: ≤ 1 div por gema en barato, ≤ 10 en medio), árbol y ascensión re-optimizados. "
               "Sin habilidades que solo salen al morir un enemigo, con armadura rota por otra fuente o al recibir golpes. "
               "Heurístico (búsqueda por coordenadas). «Mapeo» = índice aproximado (DPS × cobertura de área o proyectiles). "
               "Precio = únicos + estimación de los raros. Pasa el cursor por el DPS o los iconos.")
    html = (html.replace("__SUMMARY__", summary)
            .replace("__ROWS__", json.dumps(out, ensure_ascii=False, separators=(",", ":")))
            .replace("__ICONS__", json.dumps(icons, separators=(",", ":")))
            .replace("__NODES__", json.dumps(nodes, ensure_ascii=False, separators=(",", ":"))))
    (OUT / "index.html").write_text(html)
    print(f"results/phase2/index.html: {len(out)} builds, {len(html) // 1024} KB")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
