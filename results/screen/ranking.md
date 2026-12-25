# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **4890 de 4931** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 8263. Habilidades sin daño propio (auras, buffs, etc.): 166 (lista en sin_dano.json).

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | Tasalio's Charge | 442.204 | 4.930 | 2027 | 102 | Seaglass Spear | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |  |
| Acolyte of Chayula | Falling Thunder | 428.655 | 4.550 | 1775 | 186 | Aegis Quarterstaff | Ferocity, Hit and Run, Aftershock II, Inexorable Critical, Elemental Penetration |  cond. |
| Acolyte of Chayula | Bitter Dead | 416.694 | 5.014 | 1955 | 568 | Ravenous Staff | Ferocity, Embitter, Concentrated Area, Controlled Destruction, Elemental Focus |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 342.961 | 4.276 | 1754 | 270 | Ravenous Staff | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Elemental Focus |  |
| Invoker | Falling Thunder | 341.221 | 4.550 | 1775 | 186 | Aegis Quarterstaff | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Elemental Armament II |  cond. |
| Infernalist | Arohongui's Bloodmoon | 339.807 | 6.384 | 1809 | 1863 | Ravenous Staff | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Invoker | Tasalio's Charge | 334.464 | 4.930 | 2027 | 102 | Seaglass Spear | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Titan | Bitter Dead | 334.132 | 5.699 | 2521 | 0 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Titan | Anchor Drop | 322.199 | 5.965 | 2665 | 0 | Pointed Maul | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Acolyte of Chayula | Explosive Concoction | 313.326 | 5.223 | 2069 | 186 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Lich | Bitter Dead | 312.662 | 6.935 | 1970 | 1542 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Infiltrator | Anchor Drop | 305.058 | 4.754 | 2069 | 186 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Stormweaver | Bitter Dead | 304.663 | 6.190 | 1885 | 1251 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Invoker | Arohongui's Bloodmoon | 304.512 | 4.276 | 1754 | 270 | Ravenous Staff | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Assassin | Anchor Drop | 304.269 | 4.739 | 2069 | 186 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Acolyte of Chayula | Fangs of Agnar | 301.203 | 4.958 | 2016 | 102 | Vampiric Longsword | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Concentrated Area |  |
| Acolyte of Chayula | Acidic Concoction | 298.895 | 4.999 | 2058 | 102 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Chronomancer | Bitter Dead | 297.506 | 6.190 | 1885 | 1251 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Invoker | Bitter Dead | 294.324 | 5.115 | 1955 | 611 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Shaman | Bitter Dead | 292.864 | 5.045 | 2098 | 190 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Assassin | Arohongui's Bloodmoon | 290.044 | 4.247 | 1754 | 242 | Ravenous Staff | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Disciple of Varashta | Bitter Dead | 289.327 | 7.585 | 1885 | 1415 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Assassin | Falling Thunder | 286.240 | 4.550 | 1775 | 186 | Aegis Quarterstaff | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Inexorable Critical |  cond. |
| Infernalist | Bitter Dead | 278.436 | 7.145 | 2134 | 2011 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Assassin | Bitter Dead | 275.552 | 5.224 | 1955 | 724 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Cold Attunement, Elemental Focus |  |
| Master at Arms | Anchor Drop | 275.384 | 4.918 | 2188 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Blood Mage | Bitter Dead | 273.773 | 208054 | 2186 | 1276 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  EHP? |
| Knight | Anchor Drop | 269.926 | 4.865 | 2129 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Titan | Bleeding Concoction | 268.581 | 5.592 | 2456 | 0 | ninguna | Brutality II, Concentrated Area, Deep Cuts II, Heft, Inexorable Critical |  |
| Spirit Walker | Bleeding Concoction | 267.705 | 4.358 | 2058 | 0 | ninguna | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Assassin | Tasalio's Charge | 265.403 | 4.905 | 2016 | 102 | Seaglass Spear | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Cold Attunement |  |
| Stormweaver | Arohongui's Bloodmoon | 263.227 | 5.811 | 1666 | 1279 | Ravenous Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Amazon | Bleeding Concoction | 262.933 | 4.358 | 2058 | 0 | ninguna | Concentrated Area, Pure Brutality, Deep Cuts II, Heft, Inexorable Critical |  |
| Acolyte of Chayula | Anchor Drop | 261.699 | 4.864 | 2100 | 186 | Pointed Maul | Bleed II, Concentrated Area, Heavy Swing, Brutality II, Cooldown Recovery II |  |
| Spirit Walker | Anchor Drop | 260.129 | 4.358 | 2058 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Amazon | Falling Thunder | 258.601 | 4.498 | 1775 | 0 | Aegis Quarterstaff | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Elemental Armament II |  cond. |
| Ritualist | Anchor Drop | 258.282 | 4.477 | 2116 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Gemling Legionnaire | Anchor Drop | 257.367 | 5.185 | 2314 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Cooldown Recovery II, Concentrated Area |  |
| Ritualist | Bleeding Concoction | 256.650 | 4.477 | 2116 | 0 | ninguna | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Assassin | Bleeding Concoction | 256.207 | 4.644 | 1974 | 186 | ninguna | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |

## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)

| Ascensión | Habilidad | DPS | EHP | Soportes |  |
|---|---|---|---|---|---|
| Acolyte of Chayula | Detonate Living | 930.092 | 5.076 | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Brutality II |  |
| Infernalist | Detonate Living | 869.572 | 6.017 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Titan | Detonate Living | 769.917 | 6.006 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Blood Mage | Detonate Living | 672.438 | 208054 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  EHP? |
| Oracle | Detonate Living | 671.249 | 5.226 | Ferocity, Concentrated Area, Inexorable Critical, Pure Brutality, Deliberation |  |
| Assassin | Detonate Living | 657.522 | 5.076 | Inexorable Critical, Ferocity, Concentrated Area, Brutality II, Deliberation |  |
| Invoker | Detonate Living | 624.639 | 5.162 | Inexorable Critical, Ferocity, Concentrated Area, Extraction, Deliberation |  |
| Deadeye | Detonate Living | 601.872 | 4.764 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Bleed III |  |
| Lich | Detonate Living | 564.902 | 6.301 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Stormweaver | Detonate Living | 562.625 | 5.649 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Disciple of Varashta | Bitter Dead | 2.194 | 289.327 | 7.585 |  |
| Acolyte of Chayula | Tasalio's Charge | 2.180 | 442.204 | 4.930 |  |
| Infernalist | Arohongui's Bloodmoon | 2.169 | 339.807 | 6.384 |  |
| Lich | Bitter Dead | 2.168 | 312.662 | 6.935 |  |
| Acolyte of Chayula | Bitter Dead | 2.090 | 416.694 | 5.014 |  |
| Infernalist | Bitter Dead | 1.989 | 278.436 | 7.145 |  |
| Acolyte of Chayula | Falling Thunder | 1.950 | 428.655 | 4.550 |  cond. |
| Titan | Anchor Drop | 1.922 | 322.199 | 5.965 |  |
| Titan | Bitter Dead | 1.904 | 334.132 | 5.699 |  |
| Stormweaver | Bitter Dead | 1.886 | 304.663 | 6.190 |  |
| Chronomancer | Bitter Dead | 1.842 | 297.506 | 6.190 |  |
| Disciple of Varashta | Arohongui's Bloodmoon | 1.791 | 234.818 | 7.628 |  |
| Invoker | Tasalio's Charge | 1.649 | 334.464 | 4.930 |  |
| Acolyte of Chayula | Explosive Concoction | 1.636 | 313.326 | 5.223 |  |
| Lich | Arohongui's Bloodmoon | 1.619 | 255.202 | 6.342 |  |
| Invoker | Falling Thunder | 1.552 | 341.221 | 4.550 |  cond. |
| Stormweaver | Arohongui's Bloodmoon | 1.530 | 263.227 | 5.811 |  |
| Invoker | Bitter Dead | 1.505 | 294.324 | 5.115 |  |
| Titan | Bleeding Concoction | 1.502 | 268.581 | 5.592 |  |
| Acolyte of Chayula | Acidic Concoction | 1.494 | 298.895 | 4.999 |  |
| Titan | Molten Crash | 1.494 | 231.163 | 6.462 |  |
| Acolyte of Chayula | Fangs of Agnar | 1.493 | 301.203 | 4.958 |  |
| Shaman | Bitter Dead | 1.477 | 292.864 | 5.045 |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 1.467 | 342.961 | 4.276 |  |
| Infiltrator | Anchor Drop | 1.450 | 305.058 | 4.754 |  |
| Assassin | Anchor Drop | 1.442 | 304.269 | 4.739 |  |
| Assassin | Bitter Dead | 1.440 | 275.552 | 5.224 |  |
| Chronomancer | Arohongui's Bloodmoon | 1.403 | 241.456 | 5.811 |  |
| Master at Arms | Anchor Drop | 1.354 | 275.384 | 4.918 |  |
| Gemling Legionnaire | Anchor Drop | 1.334 | 257.367 | 5.185 |  |
| Disciple of Varashta | Anchor Drop | 1.325 | 207.336 | 6.388 |  |
| Knight | Anchor Drop | 1.313 | 269.926 | 4.865 |  |
| Assassin | Falling Thunder | 1.302 | 286.240 | 4.550 |  cond. |
| Invoker | Arohongui's Bloodmoon | 1.302 | 304.512 | 4.276 |  |
| Assassin | Tasalio's Charge | 1.302 | 265.403 | 4.905 |  |
| Oracle | Bitter Dead | 1.299 | 255.822 | 5.079 |  |
| Acolyte of Chayula | Anchor Drop | 1.273 | 261.699 | 4.864 |  |
| Lich | Falling Thunder | 1.242 | 239.208 | 5.193 |  cond. |
| Assassin | Arohongui's Bloodmoon | 1.232 | 290.044 | 4.247 |  |
| Lich | Tasalio's Charge | 1.226 | 192.546 | 6.369 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | 322 | 930.092 | Detonate Living | 442.204 | Tasalio's Charge | 4.721 | Detonate Living |
| Infernalist | 320 | 869.572 | Detonate Living | 339.807 | Arohongui's Bloodmoon | 5.232 | Detonate Living |
| Titan | 319 | 769.917 | Detonate Living | 334.132 | Bitter Dead | 4.624 | Detonate Living |
| Blood Mage | 320 | 672.438 | Detonate Living | 273.773 | Bitter Dead | — (EHP no fiable) |  |
| Oracle | 320 | 671.249 | Detonate Living | 255.822 | Bitter Dead | 3.508 | Detonate Living |
| Assassin | 320 | 657.522 | Detonate Living | 304.269 | Anchor Drop | 3.337 | Detonate Living |
| Invoker | 320 | 624.639 | Detonate Living | 341.221 | Falling Thunder | 3.224 | Detonate Living |
| Deadeye | 319 | 601.872 | Detonate Living | 248.751 | Bitter Dead | 2.867 | Detonate Living |
| Lich | 319 | 564.902 | Detonate Living | 312.662 | Bitter Dead | 3.559 | Detonate Living |
| Stormweaver | 320 | 562.625 | Detonate Living | 304.663 | Bitter Dead | 3.178 | Detonate Living |
| Shaman | 320 | 557.711 | Detonate Living | 292.864 | Bitter Dead | 2.896 | Detonate Living |
| Amazon | 320 | 551.610 | Detonate Living | 262.933 | Bleeding Concoction | 2.635 | Detonate Living |
| Pathfinder | 324 | 551.610 | Detonate Living | 248.311 | Anchor Drop | 2.749 | Detonate Living |
| Spirit Walker | 321 | 547.366 | Detonate Living | 267.705 | Bleeding Concoction | 2.614 | Detonate Living |
| Ritualist | 319 | 542.896 | Detonate Living | 258.282 | Anchor Drop | 2.662 | Detonate Living |
| Infiltrator | 322 | 536.825 | Detonate Living | 305.058 | Anchor Drop | 2.733 | Detonate Living |
| Martial Artist | 321 | 530.877 | Detonate Living | 247.529 | Falling Thunder | 2.753 | Detonate Living |
| Chronomancer | 319 | 523.227 | Detonate Living | 297.506 | Bitter Dead | 2.956 | Detonate Living |
| Disciple of Varashta | 322 | 506.166 | Detonate Living | 289.327 | Bitter Dead | 3.528 | Detonate Living |
| Warbringer | 320 | 503.480 | Detonate Living | 223.206 | Bitter Dead | 2.626 | Detonate Living |
| Smith of Kitava | 321 | 503.480 | Detonate Living | 224.839 | Bitter Dead | 2.731 | Detonate Living |
| Gemling Legionnaire | 319 | 448.056 | Detonate Living | 257.367 | Anchor Drop | 2.467 | Detonate Living |
| Witchhunter | 319 | 398.666 | Detonate Living | 255.116 | Anchor Drop | 2.000 | Detonate Living |
| Master at Arms | 253 | 378.733 | Detonate Living | 275.384 | Anchor Drop | 1.873 | Detonate Living |
| Knight | 324 | 378.733 | Detonate Living | 269.926 | Anchor Drop | 1.843 | Detonate Living |
| Tactician | 320 | 378.733 | Detonate Living | 233.563 | Anchor Drop | 1.787 | Detonate Living |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Acolyte of Chayula | Hand of Chayula | 4,88 | 51.114 | 3.962 | Poison II, Inexorable Critical, Concentrated Area, Ferocity, Hit and Run |
| Infernalist | Apocalypse | 4,52 | 15.706 | 4.473 | Poison II, Concentrated Area, Ignite III, Controlled Destruction, Scouring Flame |
| Shaman | Apocalypse | 4,14 | 14.361 | 4.980 | Ignite III, Concentrated Area, Scouring Flame, Fire Attunement, Controlled Destruction |
| Shaman | Apocalypse | 4,14 | 14.361 | 4.980 | Ignite III, Concentrated Area, Scouring Flame, Fire Attunement, Controlled Destruction |
| Blood Mage | Apocalypse | 3,71 | 12.889 | 208054 | Poison II, Concentrated Area, Ignite III, Controlled Destruction, Swift Affliction I |
| Titan | Apocalypse | 3,35 | 11.641 | 5.858 | Ignite III, Concentrated Area, Scouring Flame, Fire Attunement, Controlled Destruction |
| Acolyte of Chayula | Toxic Domain | 3,31 | 43.916 | 4.004 | Inexorable Critical, Concentrated Area, Ferocity, Hit and Run, Overextend |
| Acolyte of Chayula | Crushing Fear | 3,21 | 249.936 | 4.405 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |
| Ritualist | Voltaic Grenade | 3,08 | 10.378 | 4.759 | Bleed III, Concentrated Area, Deliberation, Elemental Armament II, Elemental Focus |
| Ritualist | Explosive Grenade | 3,07 | 28.020 | 4.759 | Bleed III, Concentrated Area, Fire Attunement, Deliberation, Close Combat II |
| Ritualist | Sulphite Grenade | 3,06 | 12.957 | 4.730 | Bleed III, Concentrated Area, Deliberation, Elemental Armament II, Elemental Focus |
| Oracle | Apocalypse | 2,96 | 10.260 | 5.013 | Ignite III, Concentrated Area, Scouring Flame, Fire Attunement, Controlled Destruction |
| Assassin | Hand of Chayula | 2,93 | 30.727 | 3.962 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Ferocity |
| Acolyte of Chayula | Toxic Growth | 2,84 | 35.073 | 3.919 | Inexorable Critical, Concentrated Area, Ferocity, Hit and Run, Deadly Poison II |
| Titan | Molten Crash | 2,69 | 231.163 | 6.462 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |
| Acolyte of Chayula | Gathering Storm | 2,69 | 131.498 | 4.004 | Window of Opportunity II, Ferocity, Hit and Run, Inexorable Critical, Concentrated Area |
| Acolyte of Chayula | Wind Dancer | 2,68 | 16.578 | 4.047 | Poison II, Concentrated Area, Close Combat II, Charge Inhibitor, Brutality II |
| Acolyte of Chayula | Storm Wave | 2,57 | 47.175 | 4.047 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Acolyte of Chayula | Dreamer's Path | 2,54 | 69.226 | 5.750 | Poison II, Considered Casting, Controlled Destruction, Extraction, Chaos Mastery |
| Titan | Fury of the Mountain | 2,53 | 20.591 | 6.253 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |
| Assassin | Toxic Domain | 2,53 | 33.588 | 4.004 | Inexorable Critical, Concentrated Area, Brutality II, Deadly Poison II, Ferocity |
| Amazon | Siege of Sands | 2,53 | 47.238 | 4.229 | Bleed II, Poison II, Heavy Swing, Brutality II, Heft |
| Acolyte of Chayula | Freezing Salvo | 2,46 | 27.703 | 4.555 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Poisonburst Arrow | 2,43 | 64.564 | 4.180 | Poison II, Inexorable Critical, Ferocity, Hit and Run, Deliberation |
| Acolyte of Chayula | Ice Strike | 2,42 | 56.178 | 4.047 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |
| Acolyte of Chayula | Chaotic Surge | 2,41 | 63.724 | 4.732 | Poison II, Concentrated Area, Close Combat II, Charge Inhibitor, Brutality II |
| Acolyte of Chayula | Armour Piercing Rounds | 2,40 | 89.148 | 5.450 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |
| Amazon | Hand of Chayula | 2,36 | 24.690 | 3.777 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Ferocity |
| Acolyte of Chayula | Explosive Spear | 2,35 | 68.376 | 4.069 | Scouring Flame, Inexorable Critical, Concentrated Area, Swift Affliction II, Overextend |
| Invoker | Hand of Chayula | 2,35 | 24.564 | 4.032 | Poison II, Inexorable Critical, Concentrated Area, Ferocity, Brutality II |
| Acolyte of Chayula | Fangs of Agnar | 2,34 | 301.203 | 4.958 | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Concentrated Area |
| Acolyte of Chayula | Escape Shot | 2,34 | 30.542 | 4.555 | Concentrated Area, Close Combat II, Charge Inhibitor, Heavy Projectiles II, Chaos Attunement |
| Titan | Volcanic Fissure | 2,34 | 34.759 | 5.791 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |
| Lich | Wardbound Minions | 2,33 | 13.527 | 8.176 | Elemental Penetration, Feeding Frenzy II, Concentrated Area, Deliberation, Cold Attunement |
| Acolyte of Chayula | Shattering Concoction | 2,30 | 208.360 | 5.230 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Titan | Ancestral Cry | 2,27 | 39.975 | 5.791 | Fire Penetration II, Concentrated Area, Elemental Armament II, Elemental Focus, Fire Attunement |
| Ritualist | Plasma Blast | 2,26 | 88.443 | 5.359 | Bleed III, Ferocity, Hit and Run, Deliberation, Lightning Attunement |
| Acolyte of Chayula | Haemorrhage | 2,25 | 14.083 | 5.223 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Inexorable Critical |
| Acolyte of Chayula | Gas Arrow | 2,25 | 162.019 | 4.555 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Martial Artist | Hand of Chayula | 2,24 | 23.505 | 4.053 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Ferocity |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 930.092 | 1,69 | 5.076 | 4.721 | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Brutality II |  |
| Tasalio's Charge | 442.204 | 2,14 | 4.930 | 2.180 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |  |
| Falling Thunder | 428.655 | 2,14 | 4.550 | 1.950 | Ferocity, Hit and Run, Aftershock II, Inexorable Critical, Elemental Penetration |  cond. |
| Bitter Dead | 416.694 | 1,72 | 5.014 | 2.090 | Ferocity, Embitter, Concentrated Area, Controlled Destruction, Elemental Focus |  |
| Detonate Dead | 402.218 | 1,31 | 4.483 | 1.803 | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Extraction |  |
| Arohongui's Bloodmoon | 342.961 | 1,52 | 4.276 | 1.467 | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Elemental Focus |  |
| Explosive Concoction | 313.326 | 1,81 | 5.223 | 1.636 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Fangs of Agnar | 301.203 | 2,34 | 4.958 | 1.493 | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Concentrated Area |  |
| Acidic Concoction | 298.895 | 1,88 | 4.999 | 1.494 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Anchor Drop | 261.699 | 1,06 | 4.864 | 1.273 | Bleed II, Concentrated Area, Heavy Swing, Brutality II, Cooldown Recovery II |  |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 551.610 | 1,00 | 4.776 | 2.635 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Detonate Dead | 370.147 | 1,21 | 3.904 | 1.445 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Bleeding Concoction | 262.933 | 1,26 | 4.358 | 1.146 | Concentrated Area, Pure Brutality, Deep Cuts II, Heft, Inexorable Critical |  |
| Falling Thunder | 258.601 | 1,29 | 4.498 | 1.163 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Elemental Armament II |  cond. |
| Anchor Drop | 252.741 | 1,03 | 4.405 | 1.113 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Tasalio's Charge | 246.035 | 1,19 | 4.757 | 1.170 | Ferocity, Hit and Run, Inexorable Critical, Elemental Penetration, Concentrated Area |  |
| Bitter Dead | 230.387 | 0,95 | 4.820 | 1.110 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Hammer of the Gods | 191.858 | 1,23 | 4.382 | 841 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Explosive Concoction | 180.261 | 1,04 | 5.288 | 953 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 178.417 | 1,12 | 4.954 | 884 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 657.522 | 1,20 | 5.076 | 3.337 | Inexorable Critical, Ferocity, Concentrated Area, Brutality II, Deliberation |  |
| Anchor Drop | 304.269 | 1,24 | 4.739 | 1.442 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Arohongui's Bloodmoon | 290.044 | 1,28 | 4.247 | 1.232 | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Falling Thunder | 286.240 | 1,43 | 4.550 | 1.302 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Inexorable Critical |  cond. |
| Detonate Dead | 286.143 | 0,93 | 4.344 | 1.243 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Bitter Dead | 275.552 | 1,14 | 5.224 | 1.440 | Ferocity, Concentrated Area, Controlled Destruction, Cold Attunement, Elemental Focus |  |
| Tasalio's Charge | 265.403 | 1,29 | 4.905 | 1.302 | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Cold Attunement |  |
| Bleeding Concoction | 256.207 | 1,23 | 4.644 | 1.190 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 250.892 | 1,60 | 4.544 | 1.140 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Boneshatter | 224.534 | 1,56 | 4.523 | 1.016 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 672.438 | 1,22 | 208054 | 139.903 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  EHP? |
| Detonate Dead | 311.377 | 1,02 | 208054 | 64.783 | Ferocity, Inexorable Critical, Concentrated Area, Brutality II, Bleed III |  EHP? |
| Bitter Dead | 273.773 | 1,13 | 208054 | 56.960 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  EHP? |
| Arohongui's Bloodmoon | 242.596 | 1,07 | 208054 | 50.473 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  EHP? |
| Falling Thunder | 200.639 | 1,00 | 208054 | 41.744 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Elemental Armament II |  EHP? cond. |
| Anchor Drop | 157.001 | 0,64 | 208054 | 32.665 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  EHP? |
| Tasalio's Charge | 152.624 | 0,74 | 208054 | 31.754 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Inexorable Critical |  EHP? |
| Bleeding Concoction | 144.078 | 0,69 | 208054 | 29.976 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  EHP? |
| Acidic Concoction | 137.160 | 0,86 | 208054 | 28.537 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  EHP? |
| Explosive Concoction | 134.270 | 0,78 | 208054 | 27.935 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 523.227 | 0,95 | 5.649 | 2.956 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Bitter Dead | 297.506 | 1,23 | 6.190 | 1.842 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Detonate Dead | 241.818 | 0,79 | 5.332 | 1.289 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 241.456 | 1,07 | 5.811 | 1.403 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Deliberation |  |
| Anchor Drop | 217.131 | 0,88 | 5.170 | 1.123 | Bleed II, Heavy Swing, Cooldown Recovery II, Pure Brutality, Concentrated Area |  |
| Falling Thunder | 203.823 | 1,02 | 4.644 | 947 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Elemental Armament II |  cond. |
| Bleeding Concoction | 171.593 | 0,82 | 5.067 | 870 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Tasalio's Charge | 159.910 | 0,77 | 5.587 | 893 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Inexorable Critical |  |
| Hammer of the Gods | 146.497 | 0,94 | 5.067 | 742 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Boneshatter | 136.982 | 0,95 | 5.027 | 689 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 601.872 | 1,10 | 4.764 | 2.867 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Bleed III |  |
| Detonate Dead | 394.978 | 1,29 | 3.869 | 1.528 | Bleed III, Concentrated Area, Ferocity, Pure Brutality, Inexorable Critical |  |
| Bitter Dead | 248.751 | 1,03 | 4.855 | 1.208 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Anchor Drop | 248.311 | 1,01 | 4.354 | 1.081 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bleeding Concoction | 247.560 | 1,19 | 4.354 | 1.078 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deep Cuts II |  |
| Tasalio's Charge | 233.088 | 1,13 | 5.156 | 1.202 | Ferocity, Elemental Penetration, Hit and Run, Inexorable Critical, Concentrated Area |  |
| Explosive Concoction | 207.763 | 1,20 | 5.503 | 1.143 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Arohongui's Bloodmoon | 188.704 | 0,84 | 3.780 | 713 | Ferocity, Inexorable Critical, Extraction, Concentrated Area, Deliberation |  |
| Acidic Concoction | 188.216 | 1,19 | 5.560 | 1.046 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Falling Thunder | 177.367 | 0,89 | 4.638 | 823 | Ferocity, Hit and Run, Aftershock II, Elemental Armament II, Elemental Focus |  cond. |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 506.166 | 0,92 | 6.970 | 3.528 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Bitter Dead | 289.327 | 1,20 | 7.585 | 2.194 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Detonate Dead | 235.667 | 0,77 | 7.143 | 1.683 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 234.818 | 1,04 | 7.628 | 1.791 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Deliberation |  |
| Anchor Drop | 207.336 | 0,84 | 6.388 | 1.325 | Bleed II, Cooldown Recovery II, Heavy Swing, Pure Brutality, Concentrated Area |  |
| Falling Thunder | 199.486 | 1,00 | 5.452 | 1.088 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Elemental Armament II |  cond. |
| Bleeding Concoction | 169.328 | 0,81 | 6.181 | 1.047 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Tasalio's Charge | 156.286 | 0,76 | 6.282 | 982 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Inexorable Critical |  |
| Hammer of the Gods | 142.796 | 0,91 | 6.181 | 883 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Boneshatter | 134.124 | 0,93 | 6.141 | 824 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 448.056 | 0,82 | 5.506 | 2.467 | Ferocity, Concentrated Area, Pure Brutality, Bleed III, Considered Casting |  |
| Detonate Dead | 354.318 | 1,16 | 4.132 | 1.464 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 257.367 | 1,05 | 5.185 | 1.334 | Bleed II, Heavy Swing, Pure Brutality, Cooldown Recovery II, Concentrated Area |  |
| Bleeding Concoction | 227.124 | 1,09 | 4.962 | 1.127 | Concentrated Area, Brutality II, Heft, Deep Cuts II, Swift Affliction II |  |
| Tasalio's Charge | 212.920 | 1,03 | 5.302 | 1.129 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Explosive Concoction | 194.748 | 1,13 | 6.202 | 1.208 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Boneshatter | 192.274 | 1,34 | 5.152 | 991 | Bleed II, Heavy Swing, Poison II, Concentrated Area, Brutality II |  |
| Falling Thunder | 183.135 | 0,92 | 4.574 | 838 | Ferocity, Hit and Run, Aftershock II, Elemental Focus, Elemental Armament II |  cond. |
| Arohongui's Bloodmoon | 160.848 | 0,71 | 3.892 | 626 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Elemental Penetration |  |
| Hammer of the Gods | 155.776 | 1,00 | 5.331 | 830 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 869.572 | 1,58 | 6.017 | 5.232 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Detonate Dead | 355.866 | 1,16 | 6.736 | 2.397 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Arohongui's Bloodmoon | 339.807 | 1,50 | 6.384 | 2.169 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Bitter Dead | 278.436 | 1,15 | 7.145 | 1.989 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Falling Thunder | 206.632 | 1,03 | 4.663 | 964 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Elemental Armament II |  cond. |
| Anchor Drop | 158.684 | 0,65 | 4.685 | 743 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Tasalio's Charge | 158.207 | 0,77 | 6.269 | 992 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Inexorable Critical |  |
| Acidic Concoction | 144.019 | 0,91 | 5.414 | 780 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Explosive Concoction | 140.980 | 0,81 | 5.372 | 757 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 140.702 | 0,67 | 5.010 | 705 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 536.825 | 0,98 | 5.090 | 2.733 | Ferocity, Inexorable Critical, Concentrated Area, Brutality II, Deliberation |  |
| Anchor Drop | 305.058 | 1,24 | 4.754 | 1.450 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Arohongui's Bloodmoon | 238.047 | 1,05 | 4.261 | 1.014 | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Falling Thunder | 235.223 | 1,18 | 4.564 | 1.074 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Inexorable Critical |  cond. |
| Detonate Dead | 233.276 | 0,76 | 4.359 | 1.017 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Bitter Dead | 232.604 | 0,96 | 5.239 | 1.219 | Ferocity, Concentrated Area, Controlled Destruction, Cold Attunement, Elemental Focus |  |
| Tasalio's Charge | 217.609 | 1,05 | 4.919 | 1.070 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Cold Attunement |  |
| Bleeding Concoction | 208.576 | 1,00 | 4.659 | 972 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 197.277 | 1,26 | 4.558 | 899 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Boneshatter | 176.268 | 1,22 | 4.537 | 800 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 624.639 | 1,14 | 5.162 | 3.224 | Inexorable Critical, Ferocity, Concentrated Area, Extraction, Deliberation |  |
| Falling Thunder | 341.221 | 1,71 | 4.550 | 1.552 | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Elemental Armament II |  cond. |
| Tasalio's Charge | 334.464 | 1,62 | 4.930 | 1.649 | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Arohongui's Bloodmoon | 304.512 | 1,35 | 4.276 | 1.302 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Bitter Dead | 294.324 | 1,22 | 5.115 | 1.505 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Detonate Dead | 262.159 | 0,86 | 4.565 | 1.197 | Ferocity, Inexorable Critical, Concentrated Area, Extraction, Deliberation |  |
| Anchor Drop | 243.547 | 0,99 | 4.885 | 1.190 | Bleed II, Heavy Swing, Concentrated Area, Pure Brutality, Cooldown Recovery II |  |
| Bleeding Concoction | 236.232 | 1,13 | 4.815 | 1.137 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Fangs of Agnar | 217.734 | 1,69 | 4.958 | 1.080 | Inexorable Critical, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Explosive Concoction | 201.724 | 1,17 | 5.223 | 1.054 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 378.733 | 0,69 | 4.866 | 1.843 | Ferocity, Concentrated Area, Pure Brutality, Bleed III, Inexorable Critical |  |
| Detonate Dead | 306.051 | 1,00 | 4.120 | 1.261 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 269.926 | 1,10 | 4.865 | 1.313 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Tasalio's Charge | 189.021 | 0,92 | 4.891 | 924 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Void Illusion | 172.786 | 1,35 | 4.797 | 829 | Bleed II, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Explosive Concoction | 168.812 | 0,98 | 5.621 | 949 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 161.294 | 0,77 | 4.685 | 756 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 157.323 | 1,00 | 4.703 | 740 | Bleed II, Brutality II, Concentrated Area, Heavy Swing, Deliberation |  cond. |
| Acidic Concoction | 151.840 | 0,96 | 4.946 | 751 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Boneshatter | 146.797 | 1,02 | 4.657 | 684 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 564.902 | 1,03 | 6.301 | 3.559 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Bitter Dead | 312.662 | 1,29 | 6.935 | 2.168 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 255.202 | 1,13 | 6.342 | 1.619 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Falling Thunder | 239.208 | 1,20 | 5.193 | 1.242 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Inexorable Critical |  cond. |
| Detonate Dead | 234.297 | 0,77 | 6.501 | 1.523 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Tasalio's Charge | 192.546 | 0,93 | 6.369 | 1.226 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Elemental Penetration |  |
| Explosive Concoction | 168.109 | 0,97 | 5.921 | 995 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Acidic Concoction | 167.304 | 1,05 | 5.965 | 998 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Anchor Drop | 153.459 | 0,62 | 5.722 | 878 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bleeding Concoction | 140.702 | 0,67 | 5.654 | 795 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 530.877 | 0,97 | 5.185 | 2.753 | Ferocity, Inexorable Critical, Concentrated Area, Brutality II, Deliberation |  |
| Falling Thunder | 247.529 | 1,24 | 4.653 | 1.152 | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Inexorable Critical |  cond. |
| Anchor Drop | 237.921 | 0,97 | 4.908 | 1.168 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bitter Dead | 235.401 | 0,97 | 5.138 | 1.210 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Arohongui's Bloodmoon | 230.850 | 1,02 | 4.374 | 1.010 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 228.263 | 0,75 | 4.589 | 1.047 | Ferocity, Bleed III, Concentrated Area, Brutality II, Inexorable Critical |  |
| Bleeding Concoction | 226.402 | 1,09 | 4.838 | 1.095 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Tasalio's Charge | 226.211 | 1,10 | 4.981 | 1.127 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 189.904 | 1,21 | 4.689 | 890 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Boneshatter | 178.630 | 1,24 | 4.689 | 838 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 378.733 | 0,69 | 4.946 | 1.873 | Ferocity, Concentrated Area, Pure Brutality, Bleed III, Inexorable Critical |  |
| Detonate Dead | 306.051 | 1,00 | 4.075 | 1.247 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 275.384 | 1,12 | 4.918 | 1.354 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Tasalio's Charge | 192.878 | 0,93 | 5.281 | 1.019 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Void Illusion | 178.532 | 1,40 | 5.181 | 925 | Bleed II, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Explosive Concoction | 175.544 | 1,01 | 6.055 | 1.063 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 166.616 | 0,80 | 5.075 | 846 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 164.180 | 1,05 | 5.089 | 835 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Acidic Concoction | 157.827 | 0,99 | 5.339 | 843 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Boneshatter | 151.633 | 1,05 | 5.043 | 765 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 671.249 | 1,22 | 5.226 | 3.508 | Ferocity, Concentrated Area, Inexorable Critical, Pure Brutality, Deliberation |  |
| Detonate Dead | 287.726 | 0,94 | 4.509 | 1.297 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Bitter Dead | 255.822 | 1,06 | 5.079 | 1.299 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 227.877 | 1,01 | 4.556 | 1.038 | Ferocity, Inexorable Critical, Concentrated Area, Extraction, Elemental Penetration |  |
| Tasalio's Charge | 208.421 | 1,01 | 5.098 | 1.062 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Elemental Armament II |  |
| Anchor Drop | 190.140 | 0,77 | 5.307 | 1.009 | Bleed III, Heavy Swing, Concentrated Area, Pure Brutality, Cooldown Recovery II |  |
| Acidic Concoction | 158.803 | 1,00 | 5.076 | 806 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Explosive Concoction | 157.398 | 0,91 | 5.118 | 806 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Falling Thunder | 147.431 | 0,74 | 4.568 | 673 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Elemental Armament II |  cond. |
| Fangs of Agnar | 135.387 | 1,05 | 5.013 | 679 | Ferocity, Hit and Run, Concentrated Area, Aftershock II, Elemental Armament II |  |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 551.610 | 1,00 | 4.984 | 2.749 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Detonate Dead | 370.147 | 1,21 | 4.048 | 1.499 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Anchor Drop | 248.311 | 1,01 | 4.536 | 1.126 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bleeding Concoction | 245.412 | 1,18 | 4.536 | 1.113 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Inexorable Critical |  |
| Bleeding Concoction | 245.412 | 1,18 | 4.536 | 1.113 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Inexorable Critical |  |
| Bitter Dead | 222.664 | 0,92 | 5.146 | 1.146 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Tasalio's Charge | 208.225 | 1,01 | 5.422 | 1.129 | Elemental Penetration, Ferocity, Hit and Run, Inexorable Critical, Concentrated Area |  |
| Explosive Concoction | 183.015 | 1,06 | 5.844 | 1.070 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Explosive Concoction | 183.015 | 1,06 | 5.844 | 1.070 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 178.535 | 1,14 | 4.638 | 828 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 542.896 | 0,99 | 4.903 | 2.662 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Detonate Dead | 365.203 | 1,19 | 4.006 | 1.463 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Anchor Drop | 258.282 | 1,05 | 4.477 | 1.156 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bleeding Concoction | 256.650 | 1,23 | 4.477 | 1.149 | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Falling Thunder | 226.111 | 1,13 | 4.619 | 1.044 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Elemental Armament II |  cond. |
| Tasalio's Charge | 223.029 | 1,08 | 4.882 | 1.089 | Ferocity, Hit and Run, Inexorable Critical, Elemental Penetration, Concentrated Area |  |
| Bitter Dead | 212.416 | 0,88 | 4.948 | 1.051 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Hammer of the Gods | 193.181 | 1,23 | 4.498 | 869 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Explosive Concoction | 166.959 | 0,97 | 5.428 | 906 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Void Illusion | 165.888 | 1,30 | 4.595 | 762 | Bleed III, Concentrated Area, Pure Brutality, Heft, Close Combat II |  |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 557.711 | 1,01 | 5.193 | 2.896 | Ferocity, Concentrated Area, Inexorable Critical, Brutality II, Deliberation |  |
| Bitter Dead | 292.864 | 1,21 | 5.045 | 1.477 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Detonate Dead | 281.962 | 0,92 | 4.497 | 1.268 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Arohongui's Bloodmoon | 223.855 | 0,99 | 4.544 | 1.017 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Tasalio's Charge | 219.417 | 1,06 | 5.064 | 1.111 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Elemental Armament II |  |
| Anchor Drop | 186.323 | 0,76 | 5.271 | 982 | Bleed III, Heavy Swing, Concentrated Area, Brutality II, Cooldown Recovery II |  |
| Explosive Concoction | 174.344 | 1,01 | 5.084 | 886 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 173.358 | 1,09 | 5.042 | 874 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Falling Thunder | 166.641 | 0,83 | 4.539 | 756 | Ferocity, Hit and Run, Aftershock II, Elemental Armament II, Elemental Focus |  cond. |
| Fangs of Agnar | 132.352 | 1,03 | 4.980 | 659 | Ferocity, Hit and Run, Concentrated Area, Aftershock II, Elemental Armament II |  |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 503.480 | 0,92 | 5.425 | 2.731 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Detonate Dead | 258.052 | 0,84 | 4.542 | 1.172 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Bitter Dead | 224.839 | 0,93 | 5.147 | 1.157 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Anchor Drop | 192.276 | 0,78 | 5.361 | 1.031 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Arohongui's Bloodmoon | 159.773 | 0,71 | 4.444 | 710 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Bleeding Concoction | 143.128 | 0,69 | 5.032 | 720 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Inexorable Critical |  |
| Explosive Concoction | 136.705 | 0,79 | 5.208 | 712 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Tasalio's Charge | 136.604 | 0,66 | 5.055 | 690 | Elemental Penetration, Ferocity, Hit and Run, Inexorable Critical, Concentrated Area |  |
| Acidic Concoction | 135.528 | 0,85 | 5.276 | 715 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Molten Crash | 125.226 | 1,46 | 5.863 | 734 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 547.366 | 1,00 | 4.776 | 2.614 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Detonate Dead | 368.350 | 1,20 | 3.904 | 1.438 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Bleeding Concoction | 267.705 | 1,28 | 4.358 | 1.167 | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Anchor Drop | 260.129 | 1,06 | 4.358 | 1.134 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Falling Thunder | 240.899 | 1,20 | 4.498 | 1.084 | Ferocity, Hit and Run, Elemental Penetration, Aftershock II, Elemental Armament II |  cond. |
| Tasalio's Charge | 229.963 | 1,11 | 4.757 | 1.094 | Ferocity, Hit and Run, Inexorable Critical, Elemental Penetration, Concentrated Area |  |
| Bitter Dead | 218.947 | 0,90 | 4.820 | 1.055 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Hammer of the Gods | 194.564 | 1,24 | 4.382 | 853 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Explosive Concoction | 177.202 | 1,02 | 5.288 | 937 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 168.904 | 1,06 | 4.954 | 837 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 562.625 | 1,02 | 5.649 | 3.178 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Bitter Dead | 304.663 | 1,26 | 6.190 | 1.886 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 263.227 | 1,17 | 5.811 | 1.530 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Detonate Dead | 259.449 | 0,85 | 5.332 | 1.383 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Anchor Drop | 207.336 | 0,84 | 5.170 | 1.072 | Bleed II, Cooldown Recovery II, Heavy Swing, Pure Brutality, Concentrated Area |  |
| Falling Thunder | 199.486 | 1,00 | 4.644 | 927 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Elemental Armament II |  cond. |
| Bleeding Concoction | 169.328 | 0,81 | 5.067 | 858 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Tasalio's Charge | 156.286 | 0,76 | 5.587 | 873 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Inexorable Critical |  |
| Hammer of the Gods | 142.796 | 0,91 | 5.067 | 724 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Boneshatter | 134.124 | 0,93 | 5.027 | 674 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 378.733 | 0,69 | 4.720 | 1.787 | Ferocity, Concentrated Area, Pure Brutality, Bleed III, Inexorable Critical |  |
| Detonate Dead | 306.051 | 1,00 | 3.993 | 1.222 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 233.563 | 0,95 | 4.604 | 1.075 | Bleed II, Heavy Swing, Cooldown Recovery II, Pure Brutality, Concentrated Area |  |
| Bleeding Concoction | 198.985 | 0,95 | 4.421 | 880 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Inexorable Critical |  |
| Tasalio's Charge | 179.945 | 0,87 | 4.741 | 853 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Explosive Concoction | 173.012 | 1,00 | 5.418 | 937 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Boneshatter | 162.611 | 1,13 | 4.580 | 745 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Falling Thunder | 146.888 | 0,73 | 4.191 | 616 | Ferocity, Hit and Run, Aftershock II, Elemental Armament II, Elemental Focus |  cond. |
| Bloodstalker | 136.982 | 0,95 | 4.559 | 624 | Bleed III, Brutality II, Deliberation, Heft, Close Combat II |  |
| Hammer of the Gods | 136.670 | 0,87 | 4.694 | 642 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 769.917 | 1,40 | 6.006 | 4.624 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Detonate Dead | 381.161 | 1,25 | 4.997 | 1.905 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Bitter Dead | 334.132 | 1,38 | 5.699 | 1.904 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Anchor Drop | 322.199 | 1,31 | 5.965 | 1.922 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Bleeding Concoction | 268.581 | 1,29 | 5.592 | 1.502 | Brutality II, Concentrated Area, Deep Cuts II, Heft, Inexorable Critical |  |
| Arohongui's Bloodmoon | 238.512 | 1,06 | 4.893 | 1.167 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Elemental Penetration |  |
| Molten Crash | 231.163 | 2,69 | 6.462 | 1.494 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Falling Thunder | 210.186 | 1,05 | 4.974 | 1.045 | Elemental Penetration, Ferocity, Hit and Run, Inexorable Critical, Elemental Armament II |  cond. |
| Tasalio's Charge | 204.549 | 0,99 | 5.617 | 1.149 | Elemental Penetration, Ferocity, Hit and Run, Inexorable Critical, Concentrated Area |  |
| Hammer of the Gods | 198.404 | 1,27 | 5.859 | 1.163 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 503.480 | 0,92 | 5.215 | 2.626 | Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality, Deliberation |  |
| Detonate Dead | 258.052 | 0,84 | 4.400 | 1.135 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Bitter Dead | 223.206 | 0,92 | 4.959 | 1.107 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Anchor Drop | 187.153 | 0,76 | 5.186 | 971 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Arohongui's Bloodmoon | 159.151 | 0,70 | 4.308 | 686 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Bleeding Concoction | 143.128 | 0,69 | 4.873 | 697 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Inexorable Critical |  |
| Tasalio's Charge | 135.989 | 0,66 | 4.896 | 666 | Elemental Penetration, Ferocity, Hit and Run, Inexorable Critical, Concentrated Area |  |
| Explosive Concoction | 132.605 | 0,77 | 5.038 | 668 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 131.683 | 0,83 | 5.103 | 672 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Molten Crash | 119.335 | 1,39 | 5.687 | 679 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Living | 398.666 | 0,73 | 5.017 | 2.000 | Ferocity, Concentrated Area, Pure Brutality, Bleed III, Inexorable Critical |  |
| Detonate Dead | 322.159 | 1,05 | 4.450 | 1.434 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 255.116 | 1,04 | 4.604 | 1.174 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Bleeding Concoction | 209.458 | 1,00 | 4.762 | 997 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Inexorable Critical |  |
| Tasalio's Charge | 189.415 | 0,92 | 5.186 | 982 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Explosive Concoction | 182.118 | 1,05 | 5.832 | 1.062 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Boneshatter | 171.170 | 1,19 | 5.013 | 858 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Falling Thunder | 154.619 | 0,77 | 4.668 | 722 | Ferocity, Hit and Run, Aftershock II, Elemental Armament II, Elemental Focus |  cond. |
| Bloodstalker | 144.191 | 1,00 | 4.992 | 720 | Bleed III, Brutality II, Deliberation, Heft, Close Combat II |  |
| Hammer of the Gods | 143.863 | 0,92 | 5.130 | 738 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |

