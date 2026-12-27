"""DPS realista de las habilidades condicionadas (revisión a mano del cribado, 19-12-2026).

PoB calcula el DPS como si la habilidad se usara a su velocidad de ataque/lanzamiento sin
límite. Para algunas habilidades eso no es posible. Aquí se corrige con los datos de la fila
(optimizer/details.py) y unos escenarios explícitos. Lo que se encontró al revisar PoB 0.26:

* **Gloria** (Hammer of the Gods, Rain of Steel, Spear of Solaris…): PoB no aplica el coste de
  Gloria. La Gloria se gana con un evento (golpe, aturdimiento fuerte, ignición…) y vale el
  «Power» del monstruo: un jefe único tiene siempre 20. Cada habilidad solo gana Gloria de un
  mismo monstruo una vez cada 0,5 s. Hammer of the Gods pide 20 de Gloria y la gana con
  aturdimientos fuertes: contra un jefe, un martillo por cada aturdimiento fuerte.
* **Cadáveres** (Detonate Dead…): PoB supone siempre un cadáver de monstruo normal del nivel del
  enemigo (~33.000 de vida a nivel 83). Contra un jefe solo no hay cadáveres salvo que la build
  los genere: se limita el ritmo de uso al de cadáveres disponibles.
* **Rain of Arrows**: PoB supone que la lluvia golpea al jefe cada 0,12 s sin parar (el máximo
  por enemigo). Las flechas caen repartidas en el radio de la lluvia, así que solo una parte cae
  sobre el jefe: fracción ≈ ((radio del jefe + radio de la flecha) / radio de la lluvia)².
* **Consumo de cargas** (Oil Barrage, Rain of Arrows, Barrage…): la configuración por defecto
  tiene 0 cargas, así que PoB **no** cuenta el bonus de consumirlas. No inflan el DPS: correcto.
* **Dolencias**: el sangrado y la ignición (solo cuenta la más fuerte) mantienen su DPS mientras
  se reaplican antes de expirar; el veneno escala con las acumulaciones. Con menos usos por
  segundo se recalcula la parte de golpe y la de cada dolencia por separado.
"""
from __future__ import annotations

BOSS_POWER = 20          # Power de un jefe único
GLORY_CD = 0.5           # s entre ganancias de Gloria del mismo monstruo con la misma habilidad

# Escenarios de jefe: aturdimientos fuertes por segundo, cadáveres por segundo y radio del jefe.
SCENARIOS = {
    "pesimista": {"heavyStun": 1 / 30, "corpses": 0.0, "bossRadius": 10, "charges": 1.0, "rolls": 0.2},
    "medio": {"heavyStun": 1 / 15, "corpses": 0.5, "bossRadius": 15, "charges": 2.0, "rolls": 0.4},
    "optimista": {"heavyStun": 1 / 8, "corpses": 1.0, "bossRadius": 20, "charges": 4.0, "rolls": 0.8},
}
DEFAULT = "medio"

# Partes que gastan cargas: PoB supone las cargas llenas en cada uso. (cargas por «uso» de PoB, daño que queda sin cargas).
# Con «charges» cargas recuperadas por segundo (estimación nuestra) solo una parte de los usos sale cargada.
#   Falling Thunder: sin cargas no hay proyectiles; gasta todas (3). Eviscerate: PoB cuenta golpes, 3 por carga.
CHARGE_PARTS = {"Falling Thunder/Projectile": (3, 0.0), "Eviscerate": (1 / 3, 0.0), "Flicker Strike": (3, 0.3),
                "Spiral Volley": (3, 0.5), "Wind Serpent's Fury": (3, 0.3), "Explosive Spear/Frenzy-Charged": (1, 0.3),
                "Glacial Lance/Explosion": (1, 0.3), "Storm Lance/Frenzy-Charged": (1, 0.3)}
# Solo salen al matar (o rematar) a un enemigo: contra un jefe, nada.
ON_KILL_PARTS = {"Crushing Fear/Shockwave", "Bloodstalker/Death's Dagger", "Lightning Warp", "Devour", "Detonate Living/Explosion"}
# Explota la sombra que deja cada voltereta, si un enemigo la golpea.
ROLL_PARTS = {"Void Illusion", "Shadow Illusion"}


# Arohongui's Bloodmoon: relanzar hace crecer la misma luna, que sale al acabar su duración (1,3 s base).
# PoB cuenta cada lanzamiento como un impacto: una luna cada (duración + un lanzamiento).
GROWING_MOON = {"Arohongui's Bloodmoon"}
MOON_DURATION = 1.3


def moon_rate(casts_per_s: float) -> float:
    return 1 / (MOON_DURATION + 1 / casts_per_s)


# Habilidades que solo salen tras aturdir fuerte (Heavy Stun) a un raro/único: PoB las usa a su cadencia.
HEAVY_STUN_TRIGGERED = {"Anchor Drop"}


def _glory_uses(d: dict, sc: dict) -> float | None:
    st = d.get("skillStats") or {}
    req = st.get("active_skill_requires_X_glory")
    if not req:
        return None
    rate = 0.0
    for k, v in st.items():
        if "glory_per_" not in k:
            continue
        if k.startswith("virtual_hundred_times") or k.startswith("active_skill_hundred_times"):
            v = v / 100
        event = k.split("glory_per_", 1)[1]
        ev_rate = sc["heavyStun"] if "heavy_stun" in event else 1 / GLORY_CD
        mp = BOSS_POWER * v / 100 if "mp_%" in k else v
        rate += ev_rate * mp
    if rate == 0:  # Gloria por otra vía (no la da la gema): se supone la cadencia máxima
        rate = BOSS_POWER / GLORY_CD
    return rate / req


def _ailment_factor(u: float, s: float, dur: float | None, stacking: bool) -> float:
    if not dur or s <= 0:
        return u / s if s > 0 else 1.0
    up = lambda x: min(1.0, x * dur)
    f = up(u) / up(s) if up(s) > 0 else 1.0
    if stacking:
        f *= max(1.0, u * dur) / max(1.0, s * dur)
    return f


def adjust(d: dict, scenario: str = DEFAULT) -> dict:
    """Devuelve {'dps', 'ratio', 'kind', 'note'} con el DPS contra jefe en ese escenario."""
    sc = SCENARIOS[scenario]
    comb = d.get("CombinedDPS") or 0.0
    s = d.get("Speed") or 0.0
    hit = d.get("TotalDPS") or 0.0
    bleed, poison, ignite = (d.get("BleedDPS") or 0.0), (d.get("PoisonDPS") or 0.0), (d.get("IgniteDPS") or 0.0)
    rest = max(0.0, comb - hit - bleed - poison - ignite)
    kind, note, hit_ratio, u = None, "", 1.0, s

    part = f'{d.get("gem")}/{d.get("part")}'
    gu = _glory_uses(d, sc)
    if gu is not None and s > 0:
        u = min(s, gu)
        kind = "gloria"
        note = f"Gloria: {u:.3g} usos/s (PoB {s:.3g})"
    elif (part in ON_KILL_PARTS or d.get("gem") in ON_KILL_PARTS) and s > 0:
        u, kind, note = 0.0, "al matar", "solo sale al matar: nada contra un jefe"
    elif d.get("gem") in ROLL_PARTS and s > 0:
        u = min(s, sc["rolls"])
        kind = "voltereta"
        note = f"una explosión por voltereta: {u:.3g}/s (PoB {s:.3g})"
    elif (part in CHARGE_PARTS or d.get("gem") in CHARGE_PARTS) and s > 0:
        per, rest_frac = CHARGE_PARTS.get(part) or CHARGE_PARTS[d["gem"]]
        full = min(1.0, sc["charges"] / (per * s))
        u = s * (full + (1 - full) * rest_frac)
        if u < s * 0.999:
            kind = "cargas"
            note = f"gasta {per * s:.3g} cargas/s y se recuperan unas {sc['charges']:g}/s"
    elif d.get("gem") in GROWING_MOON and s > 0:
        u = moon_rate(s)
        kind = "luna"
        note = f"una luna cada {1 / u:.2f} s (PoB cuenta cada lanzamiento: {s:.3g}/s)"
    elif d.get("gem") in HEAVY_STUN_TRIGGERED and s > 0:
        u = min(s, sc["heavyStun"])
        kind = "aturdimiento"
        note = f"tras aturdir fuerte: {u:.3g} usos/s (PoB {s:.3g})"
    elif (d.get("explodeCorpse") or d.get("gem") == "Bitter Dead") and s > 0:
        u = min(s, sc["corpses"])
        kind = "cadáver"
        note = f"cadáveres: {u:.3g} usos/s (PoB {s:.3g})"
    elif d.get("gem") == "Rain of Arrows" and d.get("HitSpeed"):
        st = d.get("skillStats") or {}
        R = d.get("AreaOfEffectRadius") or 36
        r2 = st.get("active_skill_base_secondary_area_of_effect_radius", 7)
        frac = min(1.0, ((sc["bossRadius"] + r2) / R) ** 2)
        per_arrow = st.get("rain_of_arrows_delay_per_arrow", 80) / 1000
        cap = 1 / (st.get("rain_hit_delay_ms", 120) / 1000)
        real = min(cap, frac / per_arrow)
        hit_ratio = real / d["HitSpeed"]
        kind = "lluvia"
        note = f"lluvia: {real:.3g} golpes/s al jefe (PoB {d['HitSpeed']:.3g}; {frac:.0%} de las flechas)"
        u = s * hit_ratio
    if kind in ("gloria", "cadáver", "aturdimiento", "luna", "cargas", "al matar", "voltereta"):
        hit_ratio = u / s if s else 0.0
    if kind is None:
        return {"dps": comb, "ratio": 1.0, "kind": None, "note": ""}

    dps = (hit + rest) * hit_ratio
    dps += bleed * _ailment_factor(u, s, d.get("BleedDuration"), stacking=False)
    dps += ignite * _ailment_factor(u, s, d.get("IgniteDuration"), stacking=False)
    dps += poison * _ailment_factor(u, s, d.get("PoisonDuration"), stacking=True)
    return {"dps": dps, "ratio": dps / comb if comb else 0.0, "kind": kind, "note": note}


def all_scenarios(d: dict) -> dict:
    return {k: adjust(d, k) for k in SCENARIOS}


# --- Limpiar mapas -------------------------------------------------------------------------------------------------
# Tiempo en limpiar un grupo tipo: 25 enemigos normales y uno raro. Vida base de un monstruo de nivel 82 (tabla del juego,
# en PoB): 32.956; ×3 los normales y ×40 el raro por mapa cargado (ESTIMADO). Sobrar daño no limpia más rápido: cuentan
# los enemigos por golpe y la velocidad. Así Eviscerate, que salta de enemigo en enemigo a 15–30 golpes por segundo y se
# alarga con cada muerte, deja de contar como «un solo objetivo». Misma fórmula en phase2.lua (clearTime).
PACK, PACK_LIFE, RARE_LIFE = 25, 32956 * 3, 32956 * 40


def clear_time(dps, speed, targets):
    if not dps:
        return 1e6
    speed = min(max(speed or 1, 0.1), 30)
    t = min(max(targets or 1, 1), 10)
    uses = PACK / t * max(1, PACK_LIFE / (dps / speed))
    return uses / speed + max(1 / speed, RARE_LIFE / dps)


# Habilidades que en mapas no se quedan sin cargas: cada muerte alarga el uso (Eviscerate: +1 golpe por normal, +2 mágico, +3 raro).
KILL_CHAIN = {"Eviscerate"}


def map_clear(r, factor=1.0):
    f = 1.0 if r.get("gem") in KILL_CHAIN else max(factor, 1e-3)
    return clear_time((r.get("DPS") or 0) * f, (r.get("Speed") or 1) * f, r.get("targets"))
