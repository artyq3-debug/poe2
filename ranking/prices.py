"""Paso 3: precio del equipo con la API pública de economía de poe.ninja.

Solo se usan los endpoints de economía, que poe.ninja documenta como públicos
(https://poe.ninja/docs/api). Limitación importante: poe.ninja solo da precios de
únicos (y divisas/runas/núcleos); los objetos raros NO tienen precio de mercado
fiable, así que el coste de una build es el de sus únicos equipados y se informa
cuántos raros quedaron sin valorar.

Uso:
    python3 -m ranking.prices fetch [--league NOMBRE]   → results/prices.json
    python3 -m ranking.prices build ruta.xml             → coste de una build
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PRICES = ROOT / "results" / "prices.json"
BASE = "https://poe.ninja/poe2/api/economy"
UA = "poe2-ranking (github.com/artyq3-debug/poe2; uso personal)"
UNIQUE_TYPES = ["UniqueWeapons", "UniqueArmours", "UniqueAccessories", "UniqueFlasks",
                "UniqueCharms", "UniqueJewels"]


def _get(url: str, tries: int = 3) -> dict:
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    for i in range(tries):
        try:
            with urllib.request.urlopen(req, timeout=30) as r:
                return json.load(r)
        except Exception:
            if i == tries - 1:
                raise
            time.sleep(5 * (i + 1))


def fetch(league: str | None) -> dict:
    league_name = league
    if not league:
        leagues = _get(f"{BASE}/leagues")
        # La primera es la liga de desafío actual. La API pide el campo `id` como parámetro
        # `league` (docs: EconomyLeagueDto = {id, name}); `name` es solo para mostrar.
        league = leagues[0].get("id") or leagues[0]["name"]
        league_name = leagues[0].get("name", league)
    q = lambda t: urllib.parse.urlencode({"league": league, "type": t})
    try:
        core = _get(f"{BASE}/exchange/current/overview?{q('Currency')}").get("core", {})
    except Exception:
        core = {}
    uniques: dict[str, float] = {}
    listings: dict[str, int] = {}
    corrupted: dict[str, float] = {}
    for t in UNIQUE_TYPES:
        for line in _get(f"{BASE}/stash/current/item/overview?{q(t)}").get("lines", []):
            if line.get("primaryValue") is None:
                continue
            name, v = line["name"], float(line["primaryValue"])
            if line.get("corrupted"):   # algunos únicos solo existen corruptos (Voices, Megalomaniac…)
                corrupted[name] = min(v, corrupted.get(name, v))
                continue
            if name not in uniques or v < uniques[name]:  # variante más barata
                uniques[name] = v
                listings[name] = int(line.get("listingCount") or 0)
        time.sleep(1)  # sin prisa: es un recurso comunitario
    for name, v in corrupted.items():
        uniques.setdefault(name, v)
    runes: dict[str, float] = {}
    for t in ("Runes", "SoulCores", "Idols"):
        ov = _get(f"{BASE}/exchange/current/overview?{q(t)}")
        nm = {str(i["id"]): i["name"] for i in ov.get("items", [])}
        for line in ov.get("lines", []):
            if line.get("primaryValue") is not None and str(line["id"]) in nm:
                runes[nm[str(line["id"])]] = float(line["primaryValue"])
        time.sleep(1)
    if not uniques:
        raise SystemExit(f"poe.ninja no devolvió precios para la liga {league!r}")
    # Soportes de linaje: van por el endpoint de intercambio (type=LineageSupportGems). Cada línea
    # trae un id; el nombre está en core.items (o en la propia línea, según la versión de la API).
    lineage: dict[str, float] = {}
    try:
        ex = _get(f"{BASE}/exchange/current/overview?{q('LineageSupportGems')}")
        names = {}
        items = list(ex.get("items") or []) + list((ex.get("core") or {}).get("items") or [])
        if isinstance(items, dict):
            items = [dict(v, id=k) if isinstance(v, dict) else {"id": k, "name": v} for k, v in items.items()]
        for it in items:
            if isinstance(it, dict) and it.get("id") is not None:
                names[str(it["id"])] = it.get("name") or it.get("text") or str(it["id"])
        for line in ex.get("lines", []):
            if line.get("primaryValue") is None:
                continue
            nm = line.get("name") or names.get(str(line.get("id")), str(line.get("id")))
            lineage[nm] = float(line["primaryValue"])
        (PRICES.parent / "prices_lineage_raw.json").write_text(json.dumps(ex, ensure_ascii=False)[:2_000_000])
    except Exception as e:  # no bloquea los precios de únicos
        print(f"aviso: sin precios de linaje ({e})", file=sys.stderr)
    data = {"runes": runes, "league": league_name, "leagueId": league, "unit": core.get("primary"),
            "fetched": time.strftime("%Y-%m-%d %H:%M"), "uniques": uniques,
            "listings": listings, "lineage": lineage}
    PRICES.parent.mkdir(parents=True, exist_ok=True)
    PRICES.write_text(json.dumps(data, ensure_ascii=False, indent=1))
    return data


def equipped_items(xml: str) -> list[dict]:
    """Objetos equipados de la build activa: [{'slot', 'rarity', 'name'}]."""
    items = {}
    for m in re.finditer(r'<Item\b[^>]*\bid="(\d+)"[^>]*>(.*?)</Item>', xml, re.S):
        lines = [l.strip() for l in m.group(2).splitlines() if l.strip()]
        rarity = next((l.split(":", 1)[1].strip() for l in lines if l.startswith("Rarity:")), "")
        idx = next((i for i, l in enumerate(lines) if l.startswith("Rarity:")), -1)
        name = lines[idx + 1] if 0 <= idx < len(lines) - 1 else ""
        items[m.group(1)] = {"rarity": rarity.upper(), "name": name}
    out = []
    itemset = re.search(r"<ItemSet\b[^>]*>(.*?)</ItemSet>", xml, re.S)
    for m in re.finditer(r'<Slot\b[^>]*name="([^"]+)"[^>]*itemId="(\d+)"', itemset.group(1) if itemset else xml):
        slot, iid = m.groups()
        if iid != "0" and iid in items and "Swap" not in slot:
            out.append({"slot": slot, **items[iid]})
    return out


def price_build(xml: str, table: dict) -> dict:
    uniques = table.get("uniques", {})
    total, priced, unpriced_uniques, rares = 0.0, [], [], 0
    for it in equipped_items(xml):
        if it["rarity"] == "UNIQUE":
            if it["name"] in uniques:
                total += uniques[it["name"]]
                priced.append(it["name"])
            else:
                unpriced_uniques.append(it["name"])
        elif it["rarity"] in ("RARE", "MAGIC"):
            rares += 1
    return {"price": round(total, 2), "unit": table.get("unit"), "pricedUniques": priced,
            "unpricedUniques": unpriced_uniques, "unpricedRares": rares}


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    f = sub.add_parser("fetch"); f.add_argument("--league")
    b = sub.add_parser("build"); b.add_argument("xml")
    args = ap.parse_args(argv)
    if args.cmd == "fetch":
        d = fetch(args.league)
        print(f"{len(d['uniques'])} únicos y {len(d['lineage'])} soportes de linaje con precio ({d['league']}, unidad {d['unit']})")
    else:
        table = json.loads(PRICES.read_text()) if PRICES.exists() else {}
        print(json.dumps(price_build(Path(args.xml).read_text(), table), ensure_ascii=False, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
