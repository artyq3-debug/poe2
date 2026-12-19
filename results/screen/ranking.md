# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **199 de 2900** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 363. Habilidades sin daño propio (auras, buffs, etc.): 45.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Oracle | Detonate Dead | 237.701 | 4.449 | 1709 | 220 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Shaman | Detonate Dead | 230.921 | 4.439 | 1709 | 236 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Master at Arms | Oil Barrage | 62.894 | 4.459 | 1955 | 0 | Maji Talisman | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  |
| Amazon | Rain of Arrows | 62.156 | 3.625 | 1701 | 0 | Fanatic Bow | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Spirit Walker | Rain of Arrows | 56.851 | 3.625 | 1701 | 0 | Fanatic Bow | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Knight | Oil Barrage | 56.092 | 4.449 | 1919 | 0 | Maji Talisman | Bleed III, Pure Brutality, Concentrated Area, Heft, Hit and Run |  |
| Ritualist | Rain of Arrows | 54.450 | 3.721 | 1748 | 0 | Fanatic Bow | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Assassin | Boneshatter | 51.134 | 4.371 | 1890 | 186 | Ruination Maul | Bleed II, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Assassin | Poisonburst Arrow | 40.983 | 3.792 | 1691 | 102 | Fanatic Bow | Poison III, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Infiltrator | Boneshatter | 39.672 | 4.385 | 1890 | 186 | Ruination Maul | Bleed III, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Master at Arms | Wind Blast | 37.356 | 3.964 | 1751 | 0 | Aegis Quarterstaff | Bleed II, Concentrated Area, Pure Brutality, Heavy Swing, Heft |  |
| Pathfinder | Wind Serpent's Fury | 36.537 | 3.931 | 1691 | 0 | Grand Spear | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Deadeye | Wind Serpent's Fury | 35.758 | 3.725 | 1691 | 0 | Grand Spear | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Assassin | Bone Cage | 35.164 | 4.272 | 1701 | 372 | Permafrost Staff | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heft |  |
| Knight | Wind Blast | 35.092 | 4.005 | 1741 | 0 | Aegis Quarterstaff | Bleed II, Concentrated Area, Pure Brutality, Heavy Swing, Heft |  |
| Acolyte of Chayula | Eviscerate | 34.498 | 4.835 | 1985 | 102 | Molten Shortsword | Poison III, Inexorable Critical, Close Combat II, Runic Infusion, Brutality II |  |
| Assassin | Plasma Blast | 34.384 | 5.210 | 2027 | 186 | Extravagant Crossbow | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Acolyte of Chayula | Cull The Weak | 31.160 | 4.358 | 1733 | 186 | Grand Spear | Poison II, Concentrated Area, Hit and Run, Inexorable Critical, Close Combat II |  |
| Infiltrator | Poisonburst Arrow | 30.352 | 3.806 | 1691 | 102 | Fanatic Bow | Poison III, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Master at Arms | High Velocity Rounds | 28.974 | 4.565 | 2003 | 0 | Extravagant Crossbow | Bleed II, Pure Brutality, Heft, Deliberation, Close Combat II |  |
| Infiltrator | Plasma Blast | 28.506 | 5.225 | 2027 | 186 | Extravagant Crossbow | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Infiltrator | Bone Cage | 28.404 | 4.287 | 1701 | 372 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Acolyte of Chayula | Furious Slam | 27.242 | 4.926 | 2006 | 102 | Maji Talisman | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Poison II |  |
| Knight | High Velocity Rounds | 26.927 | 4.543 | 1961 | 0 | Extravagant Crossbow | Bleed II, Pure Brutality, Heft, Deliberation, Close Combat II |  |
| Pathfinder | Bonestorm | 25.910 | 3.954 | 1701 | 0 | Permafrost Staff | Bleed III, Considered Casting, Brutality II, Heft, Inexorable Critical |  |
| Deadeye | Bonestorm | 25.678 | 3.747 | 1701 | 0 | Permafrost Staff | Bleed III, Considered Casting, Pure Brutality, Inexorable Critical, Deliberation |  |
| Acolyte of Chayula | Gas Arrow | 25.150 | 3.792 | 1691 | 102 | Fanatic Bow | Poison III, Inexorable Critical, Concentrated Area, Hit and Run, Deliberation |  |
| Lich | Plasma Blast | 23.900 | 5.686 | 2106 | 674 | Extravagant Crossbow | Hit and Run, Deliberation, Bleed III, Close Combat II, Ballistics |  |
| Acolyte of Chayula | Profane Ritual | 23.854 | 6.708 | 1632 | 1515 | Permafrost Staff | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Martial Artist | Profane Ritual | 22.829 | 6.923 | 1642 | 1562 | Permafrost Staff | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Invoker | Profane Ritual | 22.829 | 6.985 | 1632 | 1562 | Permafrost Staff | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Gemling Legionnaire | Eviscerate | 22.393 | 4.847 | 2159 | 0 | Molten Shortsword | Bleed II, Brutality II, Heft, Close Combat II, Poison II |  |
| Invoker | Furious Slam | 22.095 | 5.008 | 2006 | 130 | Maji Talisman | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heavy Swing |  |
| Martial Artist | Furious Slam | 21.562 | 5.031 | 2016 | 130 | Maji Talisman | Bleed III, Pure Brutality, Concentrated Area, Inexorable Critical, Heavy Swing |  |
| Ritualist | Explosive Grenade | 21.457 | 4.672 | 2053 | 0 | Extravagant Crossbow | Bleed III, Concentrated Area, Fire Attunement, Elemental Armament II, Deliberation |  |
| Stormweaver | Bonestorm | 20.857 | 5.152 | 1701 | 1010 | Permafrost Staff | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Witchhunter | Eviscerate | 20.486 | 4.800 | 1961 | 0 | Molten Shortsword | Bleed III, Brutality II, Heft, Close Combat II, Poison III |  |
| Amazon | Lightning Warp | 20.261 | 3.647 | 1712 | 0 | Permafrost Staff | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Lightning Attunement |  |
| Spirit Walker | Lightning Warp | 20.177 | 3.647 | 1712 | 0 | Permafrost Staff | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Lightning Attunement |  |
| Infernalist | Plasma Blast | 20.027 | 5.238 | 2282 | 995 | Extravagant Crossbow | Hit and Run, Bleed III, Deliberation, Close Combat II, Elemental Penetration |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?»).

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Oracle | Detonate Dead | 1.058 | 237.701 | 4.449 |  |
| Shaman | Detonate Dead | 1.025 | 230.921 | 4.439 |  |
| Master at Arms | Oil Barrage | 280 | 62.894 | 4.459 |  |
| Knight | Oil Barrage | 250 | 56.092 | 4.449 |  |
| Amazon | Rain of Arrows | 225 | 62.156 | 3.625 |  |
| Assassin | Boneshatter | 223 | 51.134 | 4.371 |  |
| Spirit Walker | Rain of Arrows | 206 | 56.851 | 3.625 |  |
| Ritualist | Rain of Arrows | 203 | 54.450 | 3.721 |  |
| Assassin | Plasma Blast | 179 | 34.384 | 5.210 |  |
| Infiltrator | Boneshatter | 174 | 39.672 | 4.385 |  |
| Acolyte of Chayula | Eviscerate | 167 | 34.498 | 4.835 |  |
| Acolyte of Chayula | Profane Ritual | 160 | 23.854 | 6.708 |  |
| Invoker | Profane Ritual | 159 | 22.829 | 6.985 |  |
| Martial Artist | Profane Ritual | 158 | 22.829 | 6.923 |  |
| Assassin | Poisonburst Arrow | 155 | 40.983 | 3.792 |  |
| Assassin | Bone Cage | 150 | 35.164 | 4.272 |  |
| Infiltrator | Plasma Blast | 149 | 28.506 | 5.225 |  |
| Master at Arms | Wind Blast | 148 | 37.356 | 3.964 |  |
| Pathfinder | Wind Serpent's Fury | 144 | 36.537 | 3.931 |  |
| Knight | Wind Blast | 141 | 35.092 | 4.005 |  |
| Lich | Plasma Blast | 136 | 23.900 | 5.686 |  |
| Acolyte of Chayula | Cull The Weak | 136 | 31.160 | 4.358 |  |
| Disciple of Varashta | Bonestorm | 136 | 19.647 | 6.904 |  |
| Acolyte of Chayula | Furious Slam | 134 | 27.242 | 4.926 |  |
| Deadeye | Wind Serpent's Fury | 133 | 35.758 | 3.725 |  |
| Master at Arms | High Velocity Rounds | 132 | 28.974 | 4.565 |  |
| Knight | High Velocity Rounds | 122 | 26.927 | 4.543 |  |
| Infiltrator | Bone Cage | 122 | 28.404 | 4.287 |  |
| Infiltrator | Poisonburst Arrow | 116 | 30.352 | 3.806 |  |
| Invoker | Furious Slam | 111 | 22.095 | 5.008 |  |
| Gemling Legionnaire | Eviscerate | 109 | 22.393 | 4.847 |  |
| Martial Artist | Furious Slam | 108 | 21.562 | 5.031 |  |
| Stormweaver | Bonestorm | 107 | 20.857 | 5.152 |  |
| Lich | Rapid Shot | 106 | 18.245 | 5.814 |  |
| Infernalist | Rhoa Mount | 105 | 14.025 | 7.490 |  |
| Infernalist | Plasma Blast | 105 | 20.027 | 5.238 |  |
| Lich | Rhoa Mount | 104 | 15.149 | 6.833 |  |
| Pathfinder | Bonestorm | 102 | 25.910 | 3.954 |  |
| Chronomancer | Bonestorm | 101 | 19.647 | 5.152 |  |
| Infernalist | Skeletal Brute | 100 | 12.901 | 7.773 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|
| Oracle | 9 | 237.701 | Detonate Dead | 1.058 | Detonate Dead |
| Shaman | 9 | 230.921 | Detonate Dead | 1.025 | Detonate Dead |
| Master at Arms | 15 | 62.894 | Oil Barrage | 280 | Oil Barrage |
| Amazon | 21 | 62.156 | Rain of Arrows | 225 | Rain of Arrows |
| Spirit Walker | 21 | 56.851 | Rain of Arrows | 206 | Rain of Arrows |
| Knight | 15 | 56.092 | Oil Barrage | 250 | Oil Barrage |
| Ritualist | 21 | 54.450 | Rain of Arrows | 203 | Rain of Arrows |
| Assassin | 14 | 51.134 | Boneshatter | 223 | Boneshatter |
| Infiltrator | 14 | 39.672 | Boneshatter | 174 | Boneshatter |
| Pathfinder | 12 | 36.537 | Wind Serpent's Fury | 144 | Wind Serpent's Fury |
| Deadeye | 12 | 35.758 | Wind Serpent's Fury | 133 | Wind Serpent's Fury |
| Acolyte of Chayula | 11 | 34.498 | Eviscerate | 167 | Eviscerate |
| Lich | 26 | 23.900 | Plasma Blast | 136 | Plasma Blast |
| Martial Artist | 11 | 22.829 | Profane Ritual | 158 | Profane Ritual |
| Invoker | 11 | 22.829 | Profane Ritual | 159 | Profane Ritual |
| Gemling Legionnaire | 9 | 22.393 | Eviscerate | 109 | Eviscerate |
| Stormweaver | 10 | 20.857 | Bonestorm | 107 | Bonestorm |
| Witchhunter | 9 | 20.486 | Eviscerate | 98 | Eviscerate |
| Infernalist | 26 | 20.027 | Plasma Blast | 105 | Rhoa Mount |
| Blood Mage | 26 | 19.757 | Plasma Blast | 4.111 | Plasma Blast |
| Chronomancer | 10 | 19.647 | Bonestorm | 101 | Bonestorm |
| Disciple of Varashta | 10 | 19.647 | Bonestorm | 136 | Bonestorm |
| Tactician | 9 | 19.462 | Eviscerate | 85 | Eviscerate |
| Titan | 11 | 16.592 | Disengage | 83 | Disengage |
| Smith of Kitava | 10 | 11.344 | Disengage | 50 | Disengage |
| Warbringer | 11 | 11.041 | Disengage | 48 | Disengage |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Eviscerate | 34.498 | 4.835 | 167 | Poison III, Inexorable Critical, Close Combat II, Runic Infusion, Brutality II |  |
| Cull The Weak | 31.160 | 4.358 | 136 | Poison II, Concentrated Area, Hit and Run, Inexorable Critical, Close Combat II |  |
| Furious Slam | 27.242 | 4.926 | 134 | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Poison II |  |
| Gas Arrow | 25.150 | 3.792 | 95 | Poison III, Inexorable Critical, Concentrated Area, Hit and Run, Deliberation |  |
| Profane Ritual | 23.854 | 6.708 | 160 | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Magnetic Salvo | 14.185 | 4.092 | 58 | Poison III, Hit and Run, Ballistics, Inexorable Critical, Close Combat II |  |
| Escape Shot | 13.651 | 4.007 | 55 | Concentrated Area, Inexorable Critical, Close Combat II, Ballistics, Overextend |  |
| Fury of the Mountain | 11.884 | 4.984 | 59 | Hit and Run, Concentrated Area, Fire Penetration II, Inexorable Critical, Close Combat II |  |
| Spark | 10.587 | 4.062 | 43 | Ballistics, Deliberation, Inexorable Critical, Considered Casting, Elemental Focus |  |
| Skeletal Sniper | 6.116 | 5.876 | 36 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |

### Amazon

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 62.156 | 3.625 | 225 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Lightning Warp | 20.261 | 3.647 | 74 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Lightning Attunement |  |
| Oil Grenade | 18.490 | 4.272 | 79 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Unearth | 15.797 | 3.647 | 58 | Poison III, Bleed III, Inexorable Critical, Minion Pact II, Concentrated Area |  |
| Glacial Lance | 14.180 | 3.877 | 55 | Hit and Run, Elemental Penetration, Cold Attunement, Elemental Armament II, Elemental Focus |  |
| Entangle | 11.624 | 4.251 | 49 | Poison III, Bleed II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Staggering Palm | 11.505 | 3.643 | 42 | Inexorable Critical, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Perfect Strike | 10.428 | 4.339 | 45 | Concentrated Area, Heavy Swing, Inexorable Critical, Brutality II, Deliberation |  |
| Freezing Salvo | 9.740 | 3.774 | 37 | Hit and Run, Concentrated Area, Cold Attunement, Deliberation, Ballistics |  |
| Perforate | 8.459 | 4.299 | 36 | Bleed III, Brutality II, Hit and Run, Heft, Close Combat II |  |

### Assassin

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Boneshatter | 51.134 | 4.371 | 223 | Bleed II, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Poisonburst Arrow | 40.983 | 3.792 | 155 | Poison III, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Bone Cage | 35.164 | 4.272 | 150 | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heft |  |
| Plasma Blast | 34.384 | 5.210 | 179 | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Frostbolt | 14.178 | 4.114 | 58 | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Heavy Projectiles II |  |
| Arc | 13.604 | 4.062 | 55 | Elemental Focus, Lightning Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Ice Nova | 11.646 | 4.114 | 48 | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |
| Toxic Growth | 10.456 | 3.792 | 40 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Hit and Run |  |
| Frost Wall | 7.538 | 4.213 | 32 | Spell Echo, Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus |  |
| Sandblast | 7.164 | 4.300 | 31 | Poison III, Brutality II, Inexorable Critical, Bleed III, Heft |  |

### Blood Mage

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Plasma Blast | 19.757 | 208054 | 4.111 | Hit and Run, Bleed III, Deliberation, Close Combat II, Elemental Penetration |  EHP? |
| Leap Slam | 17.439 | 208054 | 3.628 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  EHP? |
| Ice Strike | 14.429 | 208054 | 3.002 | Hit and Run, Concentrated Area, Elemental Armament II, Cold Attunement, Elemental Focus |  EHP? |
| Rapid Shot | 14.229 | 208054 | 2.961 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  EHP? |
| Rhoa Mount | 14.025 | 208054 | 2.918 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  EHP? |
| Skeletal Brute | 12.901 | 208054 | 2.684 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  EHP? |
| Rolling Magma | 11.407 | 208054 | 2.373 | Fire Penetration II, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  EHP? |
| Galvanic Rounds | 10.942 | 208054 | 2.276 | Hit and Run, Lightning Attunement, Elemental Penetration, Elemental Focus, Elemental Armament II |  EHP? |
| Ball Lightning | 10.895 | 208054 | 2.267 | Considered Casting, Inexorable Critical, Hourglass, Elemental Penetration, Concentrated Area |  EHP? |
| Tempest Flurry | 9.188 | 208054 | 1.912 | Hit and Run, Concentrated Area, Inexorable Critical, Lightning Attunement, Elemental Penetration |  EHP? |

### Chronomancer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 19.647 | 5.152 | 101 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Wing Blast | 15.322 | 5.410 | 83 | Bleed III, Concentrated Area, Pure Brutality, Hit and Run, Heavy Swing |  |
| Fireball | 11.766 | 5.558 | 65 | Fire Attunement, Controlled Destruction, Deliberation, Extraction, Considered Casting |  |
| Twister | 7.799 | 4.490 | 35 | Poison II, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skewer | 6.612 | 5.267 | 35 | Pure Brutality, Heft, Runic Infusion, Close Combat II, Inexorable Critical |  |
| Ice Shards | 2.953 | 5.566 | 16 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus |  |
| Herald of Thunder | 2.699 | 4.398 | 12 | Bleed III, Deadly Herald, Poison III, Close Combat II, Fire Attunement |  |
| Glacial Bolt | 2.567 | 5.587 | 14 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus |  |
| Engage | 2.058 | 5.239 | 11 | Chaos Attunement, Runic Infusion, Close Combat II, Brutality II, Heft |  |
| Shroud | 1.309 | 4.439 | 6 | Bleed III, Poison III, Runic Infusion, Inexorable Critical, Brutality II |  |

### Deadeye

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Wind Serpent's Fury | 35.758 | 3.725 | 133 | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Bonestorm | 25.678 | 3.747 | 96 | Bleed III, Considered Casting, Pure Brutality, Inexorable Critical, Deliberation |  |
| Armour Breaker | 18.129 | 4.419 | 80 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |
| Entangle | 11.406 | 4.179 | 48 | Poison III, Bleed II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Frostbolt | 8.287 | 3.622 | 30 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Cold Attunement |  |
| Sandblast | 6.450 | 4.303 | 28 | Bleed II, Poison III, Brutality II, Heft, Inexorable Critical |  |
| Orb of Storms | 4.240 | 3.657 | 16 | Inexorable Critical, Extraction, Elemental Focus, Deliberation, Lightning Attunement |  |
| Frost Wall | 3.071 | 3.566 | 11 | Spell Echo, Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus |  |
| Skeletal Arsonist | 1.378 | 4.478 | 6 | Fire Penetration II, Feeding Frenzy II, Fire Attunement, Concentrated Area, Elemental Armament II |  |
| Incendiary Shot | 1.125 | 4.380 | 5 | Fire Penetration II, Hit and Run, Fire Attunement, Double Barrel III, Elemental Armament II |  |

### Disciple of Varashta

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 19.647 | 6.904 | 136 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Wing Blast | 15.035 | 6.139 | 92 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Fireball | 11.448 | 7.392 | 85 | Fire Attunement, Controlled Destruction, Deliberation, Extraction, Considered Casting |  |
| Twister | 7.799 | 5.560 | 43 | Poison II, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skewer | 6.612 | 6.348 | 42 | Pure Brutality, Heft, Runic Infusion, Close Combat II, Inexorable Critical |  |
| Ice Shards | 2.886 | 6.226 | 18 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus |  |
| Herald of Thunder | 2.699 | 5.469 | 15 | Bleed III, Deadly Herald, Poison III, Close Combat II, Fire Attunement |  |
| Glacial Bolt | 2.504 | 6.245 | 16 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Focus, Elemental Armament II |  |
| Engage | 2.058 | 6.273 | 13 | Chaos Attunement, Runic Infusion, Close Combat II, Brutality II, Heft |  |
| Shroud | 1.219 | 5.510 | 7 | Bleed III, Poison III, Runic Infusion, Inexorable Critical, Cooldown Recovery II |  |

### Gemling Legionnaire

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Eviscerate | 22.393 | 4.847 | 109 | Bleed II, Brutality II, Heft, Close Combat II, Poison II |  |
| Lightning Arrow | 15.230 | 4.151 | 63 | Hit and Run, Lightning Attunement, Deliberation, Close Combat II, Ballistics |  |
| Storm Wave | 13.904 | 4.119 | 57 | Hit and Run, Elemental Penetration, Concentrated Area, Lightning Attunement, Elemental Armament II |  |
| Killing Palm | 12.146 | 4.528 | 55 | Heavy Swing, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Firestorm | 11.567 | 4.972 | 58 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Lightning Rod | 7.281 | 3.868 | 28 | Hit and Run, Concentrated Area, Lightning Attunement, Elemental Penetration, Deliberation |  |
| Rapid Assault | 6.927 | 4.307 | 30 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Thunderstorm | 5.492 | 5.023 | 28 | Considered Casting, Concentrated Area, Elemental Penetration, Hourglass, Elemental Focus |  |
| Incendiary Shot | 1.010 | 5.380 | 5 | Fire Penetration II, Hit and Run, Double Barrel III, Elemental Armament II, Fire Attunement |  |

### Infernalist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Plasma Blast | 20.027 | 5.238 | 105 | Hit and Run, Bleed III, Deliberation, Close Combat II, Elemental Penetration |  |
| Leap Slam | 17.079 | 5.423 | 93 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  |
| Rapid Shot | 14.960 | 5.693 | 85 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  |
| Ice Strike | 14.618 | 4.683 | 68 | Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus, Elemental Penetration |  |
| Rhoa Mount | 14.025 | 7.490 | 105 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Skeletal Brute | 12.901 | 7.773 | 100 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  |
| Rolling Magma | 11.886 | 5.284 | 63 | Fire Penetration II, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Galvanic Rounds | 11.343 | 5.214 | 59 | Hit and Run, Elemental Penetration, Lightning Attunement, Elemental Armament II, Runic Infusion |  |
| Tempest Flurry | 9.268 | 4.683 | 43 | Hit and Run, Concentrated Area, Inexorable Critical, Elemental Penetration, Lightning Attunement |  |
| Ball Lightning | 8.999 | 5.530 | 50 | Considered Casting, Elemental Penetration, Concentrated Area, Hourglass, Elemental Focus |  |

### Infiltrator

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Boneshatter | 39.672 | 4.385 | 174 | Bleed III, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Poisonburst Arrow | 30.352 | 3.806 | 116 | Poison III, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Plasma Blast | 28.506 | 5.225 | 149 | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Bone Cage | 28.404 | 4.287 | 122 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Frostbolt | 11.628 | 4.128 | 48 | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Heavy Projectiles II |  |
| Arc | 11.187 | 4.077 | 46 | Elemental Focus, Lightning Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Ice Nova | 9.553 | 4.128 | 39 | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |
| Toxic Growth | 7.653 | 3.806 | 29 | Poison III, Inexorable Critical, Concentrated Area, Brutality II, Hit and Run |  |
| Frost Wall | 6.233 | 4.227 | 26 | Spell Echo, Concentrated Area, Considered Casting, Inexorable Critical, Elemental Focus |  |
| Sandblast | 5.266 | 4.315 | 23 | Poison III, Brutality II, Inexorable Critical, Bleed III, Heft |  |

### Invoker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Profane Ritual | 22.829 | 6.985 | 159 | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Furious Slam | 22.095 | 5.008 | 111 | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heavy Swing |  |
| Cull The Weak | 18.139 | 4.434 | 80 | Poison III, Bleed III, Concentrated Area, Inexorable Critical, Heavy Swing |  |
| Eviscerate | 16.762 | 4.864 | 82 | Poison III, Inexorable Critical, Bleed III, Heft, Close Combat II |  |
| Gas Arrow | 10.683 | 3.861 | 41 | Poison III, Inexorable Critical, Concentrated Area, Hit and Run, Deliberation |  |
| Escape Shot | 9.270 | 4.081 | 38 | Concentrated Area, Elemental Penetration, Inexorable Critical, Close Combat II, Elemental Focus |  |
| Spark | 8.099 | 4.062 | 33 | Elemental Focus, Inexorable Critical, Deliberation, Ballistics, Lightning Attunement |  |
| Fury of the Mountain | 6.747 | 4.984 | 34 | Hit and Run, Inexorable Critical, Concentrated Area, Fire Penetration II, Elemental Armament II |  |
| Skeletal Sniper | 6.116 | 5.978 | 37 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |
| Magnetic Salvo | 5.630 | 4.167 | 23 | Poison III, Hit and Run, Chaos Attunement, Inexorable Critical, Ballistics |  |

### Knight

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Oil Barrage | 56.092 | 4.449 | 250 | Bleed III, Pure Brutality, Concentrated Area, Heft, Hit and Run |  |
| Wind Blast | 35.092 | 4.005 | 141 | Bleed II, Concentrated Area, Pure Brutality, Heavy Swing, Heft |  |
| High Velocity Rounds | 26.927 | 4.543 | 122 | Bleed II, Pure Brutality, Heft, Deliberation, Close Combat II |  |
| Pounce | 15.757 | 4.543 | 72 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Living Lightning II |  |
| Electrocuting Arrow | 15.588 | 3.853 | 60 | Hit and Run, Elemental Penetration, Deliberation, Close Combat II, Ballistics |  |
| Living Bomb | 13.109 | 4.311 | 57 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Elemental Focus |  |
| Lightning Warp | 12.779 | 3.896 | 50 | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Perforate | 11.015 | 4.539 | 50 | Bleed II, Brutality II, Heft, Close Combat II, Hit and Run |  |
| Freezing Salvo | 8.239 | 3.978 | 33 | Hit and Run, Concentrated Area, Cold Attunement, Deliberation, Chaos Attunement |  |
| Ball Lightning | 8.183 | 3.840 | 31 | Considered Casting, Concentrated Area, Elemental Penetration, Hourglass, Elemental Focus |  |

### Lich

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Plasma Blast | 23.900 | 5.686 | 136 | Hit and Run, Deliberation, Bleed III, Close Combat II, Ballistics |  |
| Ice Strike | 18.511 | 4.750 | 88 | Hit and Run, Concentrated Area, Inexorable Critical, Runic Infusion, Close Combat II |  |
| Rapid Shot | 18.245 | 5.814 | 106 | Fire Penetration II, Hit and Run, Fire Attunement, Runic Infusion, Close Combat II |  |
| Leap Slam | 17.079 | 5.650 | 96 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  |
| Rhoa Mount | 15.149 | 6.833 | 104 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Galvanic Rounds | 13.715 | 5.663 | 78 | Hit and Run, Lightning Attunement, Elemental Penetration, Runic Infusion, Elemental Armament II |  |
| Rolling Magma | 13.300 | 5.732 | 76 | Fire Penetration II, Hit and Run, Concentrated Area, Fire Attunement, Elemental Armament II |  |
| Skeletal Brute | 12.593 | 7.422 | 93 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  |
| Tempest Flurry | 11.892 | 4.750 | 56 | Hit and Run, Concentrated Area, Inexorable Critical, Runic Infusion, Close Combat II |  |
| Ball Lightning | 10.551 | 5.298 | 56 | Considered Casting, Concentrated Area, Hourglass, Inexorable Critical, Elemental Penetration |  |

### Martial Artist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Profane Ritual | 22.829 | 6.923 | 158 | Acute Affliction, Considered Casting, Hourglass, Derange, Deliberation |  |
| Furious Slam | 21.562 | 5.031 | 108 | Bleed III, Pure Brutality, Concentrated Area, Inexorable Critical, Heavy Swing |  |
| Cull The Weak | 17.358 | 4.457 | 77 | Poison II, Bleed III, Concentrated Area, Brutality II, Heavy Swing |  |
| Eviscerate | 16.591 | 4.887 | 81 | Poison III, Brutality II, Inexorable Critical, Heft, Bleed III |  |
| Gas Arrow | 10.564 | 3.882 | 41 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Hit and Run |  |
| Escape Shot | 7.339 | 4.102 | 30 | Concentrated Area, Inexorable Critical, Elemental Penetration, Cold Attunement, Close Combat II |  |
| Spark | 6.657 | 4.157 | 28 | Elemental Focus, Lightning Attunement, Deliberation, Inexorable Critical, Ballistics |  |
| Skeletal Sniper | 6.116 | 5.930 | 36 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |
| Fury of the Mountain | 5.728 | 5.037 | 29 | Fire Penetration II, Hit and Run, Concentrated Area, Fire Attunement, Elemental Armament II |  |
| Magnetic Salvo | 4.850 | 4.189 | 20 | Poison II, Chaos Attunement, Hit and Run, Ballistics, Close Combat II |  |

### Master at Arms

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Oil Barrage | 62.894 | 4.459 | 280 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  |
| Wind Blast | 37.356 | 3.964 | 148 | Bleed II, Concentrated Area, Pure Brutality, Heavy Swing, Heft |  |
| High Velocity Rounds | 28.974 | 4.565 | 132 | Bleed II, Pure Brutality, Heft, Deliberation, Close Combat II |  |
| Pounce | 17.276 | 4.565 | 79 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Living Lightning II |  |
| Electrocuting Arrow | 16.416 | 3.806 | 62 | Hit and Run, Elemental Penetration, Deliberation, Close Combat II, Ballistics |  |
| Living Bomb | 13.109 | 4.286 | 56 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Elemental Focus |  |
| Lightning Warp | 12.779 | 3.861 | 49 | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Perforate | 12.153 | 4.571 | 56 | Bleed III, Brutality II, Heft, Close Combat II, Hit and Run |  |
| Freezing Salvo | 8.608 | 4.379 | 38 | Hit and Run, Concentrated Area, Cold Attunement, Deliberation, Chaos Attunement |  |
| Ball Lightning | 8.183 | 3.800 | 31 | Considered Casting, Concentrated Area, Elemental Penetration, Hourglass, Elemental Focus |  |

### Oracle

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 237.701 | 4.449 | 1.058 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Electrocuting Arrow | 14.272 | 4.339 | 62 | Hit and Run, Deliberation, Lightning Attunement, Elemental Penetration, Elemental Armament II |  |
| Armour Piercing Rounds | 10.028 | 4.928 | 49 | Bleed III, Heft, Pure Brutality, Runic Infusion, Close Combat II |  |
| Earthquake | 7.711 | 5.068 | 39 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Hit and Run |  |
| Whirling Assault | 6.623 | 4.649 | 31 | Concentrated Area, Heavy Swing, Inexorable Critical, Brutality II, Runic Infusion |  |
| Haemorrhage | 4.348 | 5.192 | 23 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  |
| Blade Plunge | 1.576 | 5.219 | 8 | Pure Brutality, Heft, Close Combat II, Inexorable Critical, Overextend |  |
| Eye of Winter | 725 | 4.427 | 3 | Inexorable Critical, Elemental Penetration, Elemental Focus, Cold Attunement, Deliberation |  |
| Shroud | 449 | 5.672 | 3 | Bleed II, Runic Infusion, Pure Brutality, Inexorable Critical, Heft |  |

### Pathfinder

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Wind Serpent's Fury | 36.537 | 3.931 | 144 | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Bonestorm | 25.910 | 3.954 | 102 | Bleed III, Considered Casting, Brutality II, Heft, Inexorable Critical |  |
| Armour Breaker | 18.388 | 4.663 | 86 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Entangle | 11.824 | 4.353 | 51 | Poison III, Bleed II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Frostbolt | 8.337 | 3.790 | 32 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Cold Attunement |  |
| Sandblast | 6.816 | 4.540 | 31 | Bleed II, Poison III, Brutality II, Heft, Close Combat II |  |
| Orb of Storms | 4.351 | 3.826 | 17 | Inexorable Critical, Extraction, Elemental Focus, Deliberation, Lightning Attunement |  |
| Frost Wall | 3.071 | 3.715 | 11 | Spell Echo, Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus |  |
| Skeletal Arsonist | 1.378 | 4.807 | 7 | Fire Penetration II, Feeding Frenzy II, Fire Attunement, Concentrated Area, Elemental Armament II |  |
| Incendiary Shot | 1.130 | 4.647 | 5 | Fire Penetration II, Hit and Run, Fire Attunement, Double Barrel III, Elemental Armament II |  |

### Ritualist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 54.450 | 3.721 | 203 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Explosive Grenade | 21.457 | 4.672 | 100 | Bleed III, Concentrated Area, Fire Attunement, Elemental Armament II, Deliberation |  |
| Lightning Warp | 19.544 | 3.748 | 73 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Lightning Attunement |  |
| Oil Grenade | 18.548 | 4.339 | 80 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Unearth | 15.803 | 3.748 | 59 | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Glacial Lance | 12.534 | 3.984 | 50 | Hit and Run, Elemental Penetration, Cold Attunement, Elemental Focus, Elemental Armament II |  |
| Entangle | 11.718 | 4.368 | 51 | Poison II, Bleed II, Concentrated Area, Brutality II, Considered Casting |  |
| Staggering Palm | 10.663 | 3.701 | 39 | Heavy Swing, Inexorable Critical, Pure Brutality, Concentrated Area, Heft |  |
| Perfect Strike | 10.240 | 4.460 | 46 | Concentrated Area, Heavy Swing, Brutality II, Inexorable Critical, Deliberation |  |
| Freezing Salvo | 8.863 | 3.875 | 34 | Hit and Run, Concentrated Area, Cold Attunement, Deliberation, Ballistics |  |

### Shaman

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 230.921 | 4.439 | 1.025 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Electrocuting Arrow | 15.559 | 4.312 | 67 | Hit and Run, Deliberation, Close Combat II, Runic Infusion, Elemental Armament II |  |
| Armour Piercing Rounds | 9.983 | 4.873 | 49 | Bleed III, Heft, Brutality II, Runic Infusion, Close Combat II |  |
| Earthquake | 7.551 | 5.034 | 38 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Hit and Run |  |
| Whirling Assault | 5.808 | 4.619 | 27 | Concentrated Area, Heavy Swing, Inexorable Critical, Runic Infusion, Close Combat II |  |
| Haemorrhage | 4.526 | 5.134 | 23 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  |
| Blade Plunge | 1.381 | 5.187 | 7 | Brutality II, Heft, Close Combat II, Inexorable Critical, Heightened Accuracy II |  |
| Eye of Winter | 650 | 4.415 | 3 | Elemental Focus, Inexorable Critical, Deliberation, Cold Attunement, Elemental Penetration |  |
| Shroud | 396 | 5.695 | 2 | Bleed III, Runic Infusion, Pure Brutality, Inexorable Critical, Cooldown Recovery II |  |

### Smith of Kitava

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Disengage | 11.344 | 4.388 | 50 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Ball Lightning | 8.889 | 4.169 | 37 | Considered Casting, Concentrated Area, Hourglass, Extraction, Inexorable Critical |  |
| Thunderous Leap | 8.017 | 4.508 | 36 | Concentrated Area, Lightning Attunement, Elemental Penetration, Elemental Armament II, Runic Infusion |  |
| Rain of Steel | 7.027 | 5.430 | 38 | Brutality II, Heft, Close Combat II, Runic Infusion, Heavy Projectiles II |  |
| Viper's Bite | 4.762 | 4.465 | 21 | Inexorable Critical, Runic Infusion, Brutality II, Heft, Close Combat II |  |
| Rake | 4.116 | 4.541 | 19 | Heavy Swing, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skeletal Brute | 2.786 | 5.699 | 16 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  |
| Cluster Trap | 412 | 4.169 | 2 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |
| Skeletal Reaver | 342 | 5.699 | 2 | Bleed III, Feeding Frenzy II, Pure Brutality |  |
| Weaver's Trap | 312 | 4.313 | 1 | Runic Infusion, Hit and Run, Rapid Attacks II, Delayed Reaction |  |

### Spirit Walker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 56.851 | 3.625 | 206 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Lightning Warp | 20.177 | 3.647 | 74 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Lightning Attunement |  |
| Oil Grenade | 19.431 | 4.225 | 82 | Bleed III, Poison II, Concentrated Area, Brutality II, Heft |  |
| Unearth | 16.021 | 3.647 | 58 | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Glacial Lance | 13.295 | 3.877 | 52 | Hit and Run, Elemental Penetration, Cold Attunement, Elemental Focus, Elemental Armament II |  |
| Entangle | 11.880 | 4.251 | 51 | Poison III, Bleed III, Concentrated Area, Brutality II, Considered Casting |  |
| Staggering Palm | 10.732 | 3.604 | 39 | Heavy Swing, Inexorable Critical, Pure Brutality, Concentrated Area, Heft |  |
| Perfect Strike | 10.337 | 4.339 | 45 | Concentrated Area, Heavy Swing, Brutality II, Inexorable Critical, Deliberation |  |
| Freezing Salvo | 9.391 | 3.774 | 35 | Hit and Run, Concentrated Area, Cold Attunement, Deliberation, Ballistics |  |
| Living Bomb | 8.355 | 4.316 | 36 | Fire Penetration II, Considered Casting, Concentrated Area, Elemental Focus, Controlled Destruction |  |

### Stormweaver

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 20.857 | 5.152 | 107 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Wing Blast | 15.035 | 5.410 | 81 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Fireball | 12.020 | 5.558 | 67 | Fire Attunement, Controlled Destruction, Deliberation, Extraction, Considered Casting |  |
| Twister | 7.799 | 4.490 | 35 | Poison II, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skewer | 6.612 | 5.267 | 35 | Pure Brutality, Heft, Runic Infusion, Close Combat II, Inexorable Critical |  |
| Ice Shards | 2.886 | 5.566 | 16 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus |  |
| Herald of Thunder | 2.699 | 4.398 | 12 | Bleed III, Deadly Herald, Poison III, Close Combat II, Fire Attunement |  |
| Glacial Bolt | 2.504 | 5.587 | 14 | Hit and Run, Cold Attunement, Elemental Penetration, Elemental Focus, Elemental Armament II |  |
| Engage | 2.058 | 5.239 | 11 | Chaos Attunement, Runic Infusion, Close Combat II, Brutality II, Heft |  |
| Shroud | 1.219 | 4.439 | 5 | Bleed III, Poison III, Runic Infusion, Inexorable Critical, Cooldown Recovery II |  |

### Tactician

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Eviscerate | 19.462 | 4.354 | 85 | Bleed II, Brutality II, Heft, Close Combat II, Poison III |  |
| Lightning Arrow | 12.690 | 3.812 | 48 | Hit and Run, Lightning Attunement, Deliberation, Close Combat II, Ballistics |  |
| Storm Wave | 11.989 | 3.986 | 48 | Hit and Run, Elemental Penetration, Concentrated Area, Lightning Attunement, Elemental Focus |  |
| Killing Palm | 10.392 | 4.210 | 44 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Firestorm | 10.112 | 4.595 | 46 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Lightning Rod | 6.097 | 3.812 | 23 | Hit and Run, Concentrated Area, Chaos Attunement, Deliberation, Close Combat II |  |
| Thunderstorm | 4.540 | 4.444 | 20 | Considered Casting, Concentrated Area, Elemental Penetration, Hourglass, Lightning Attunement |  |
| Rapid Assault | 4.212 | 3.903 | 16 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Incendiary Shot | 879 | 4.695 | 4 | Fire Penetration II, Hit and Run, Double Barrel III, Fire Attunement, Elemental Armament II |  |

### Titan

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Disengage | 16.592 | 5.018 | 83 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Ball Lightning | 13.146 | 4.745 | 62 | Considered Casting, Inexorable Critical, Concentrated Area, Hourglass, Extraction |  |
| Earthquake | 12.603 | 5.625 | 71 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Thunderous Leap | 10.674 | 5.206 | 56 | Concentrated Area, Lightning Attunement, Elemental Penetration, Elemental Armament II, Runic Infusion |  |
| Rain of Steel | 9.240 | 6.380 | 59 | Brutality II, Heft, Close Combat II, Runic Infusion, Heavy Projectiles II |  |
| Viper's Bite | 6.942 | 5.210 | 36 | Inexorable Critical, Runic Infusion, Brutality II, Heft, Close Combat II |  |
| Rake | 5.478 | 5.220 | 29 | Heavy Swing, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skeletal Brute | 3.246 | 7.014 | 23 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  |
| Skeletal Reaver | 707 | 7.014 | 5 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Poison III |  |
| Cluster Trap | 615 | 4.745 | 3 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |

### Warbringer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Disengage | 11.041 | 4.390 | 48 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Ball Lightning | 8.889 | 4.179 | 37 | Considered Casting, Concentrated Area, Hourglass, Extraction, Inexorable Critical |  |
| Earthquake | 8.070 | 4.854 | 39 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Thunderous Leap | 7.836 | 4.511 | 35 | Concentrated Area, Lightning Attunement, Elemental Penetration, Elemental Armament II, Runic Infusion |  |
| Rain of Steel | 7.012 | 5.390 | 38 | Brutality II, Heft, Close Combat II, Runic Infusion, Heavy Projectiles II |  |
| Viper's Bite | 4.754 | 4.460 | 21 | Inexorable Critical, Runic Infusion, Brutality II, Heft, Close Combat II |  |
| Rake | 4.001 | 4.544 | 18 | Heavy Swing, Concentrated Area, Brutality II, Runic Infusion, Close Combat II |  |
| Skeletal Brute | 2.786 | 5.691 | 16 | Bleed III, Feeding Frenzy II, Pure Brutality, Heavy Swing, Heft |  |
| Cluster Trap | 412 | 4.179 | 2 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |
| Skeletal Reaver | 342 | 5.691 | 2 | Bleed III, Feeding Frenzy II, Pure Brutality |  |

### Witchhunter

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Eviscerate | 20.486 | 4.800 | 98 | Bleed III, Brutality II, Heft, Close Combat II, Poison III |  |
| Lightning Arrow | 13.358 | 4.268 | 57 | Hit and Run, Lightning Attunement, Deliberation, Close Combat II, Ballistics |  |
| Storm Wave | 12.620 | 4.453 | 56 | Hit and Run, Elemental Penetration, Concentrated Area, Lightning Attunement, Elemental Focus |  |
| Firestorm | 10.654 | 4.595 | 49 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Killing Palm | 10.392 | 4.660 | 48 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Lightning Rod | 6.418 | 4.268 | 27 | Hit and Run, Concentrated Area, Chaos Attunement, Deliberation, Close Combat II |  |
| Thunderstorm | 4.779 | 4.716 | 23 | Considered Casting, Concentrated Area, Elemental Penetration, Hourglass, Lightning Attunement |  |
| Rapid Assault | 4.433 | 4.356 | 19 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Incendiary Shot | 925 | 5.137 | 5 | Fire Penetration II, Hit and Run, Double Barrel III, Elemental Armament II, Fire Attunement |  |

