# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **4890 de 4931** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 8239. Habilidades sin daño propio (auras, buffs, etc.): 166 (lista en sin_dano.json).

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | Falling Thunder | 527.632 | 4.525 | 1775 | 186 | Aegis Quarterstaff | Ferocity, Hit and Run, Aftershock II, Rage I, Inexorable Critical |  cond. |
| Acolyte of Chayula | Bitter Dead | 523.967 | 4.911 | 2069 | 242 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Deliberation, Cold Mastery |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 483.173 | 4.247 | 1754 | 242 | Ravenous Staff | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Elemental Focus |  |
| Acolyte of Chayula | Bleeding Concoction | 474.858 | 4.597 | 2090 | 102 | ninguna | Rageforged I, Withering Touch, Concentrated Area, Heft, Brutality II |  |
| Deadeye | Spiral Volley | 469.336 | 3.697 | 1775 | 0 | Fanatic Bow | Poison III, Rageforged I, Bleed II, Brutality II, Heightened Charges |  cond. |
| Titan | Anchor Drop | 466.863 | 5.859 | 2613 | 0 | Pointed Maul | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  |
| Shaman | Bitter Dead | 464.112 | 4.897 | 2035 | 167 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Amazon | Bleeding Concoction | 463.861 | 4.272 | 2016 | 0 | ninguna | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Invoker | Bleeding Concoction | 452.478 | 4.675 | 2090 | 130 | ninguna | Withering Touch, Rageforged I, Deep Cuts II, Concentrated Area, Pure Brutality |  |
| Spirit Walker | Bleeding Concoction | 450.857 | 4.272 | 2016 | 0 | ninguna | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Deadeye | Bleeding Concoction | 439.466 | 4.243 | 2037 | 0 | ninguna | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Pathfinder | Bleeding Concoction | 438.192 | 4.421 | 2037 | 0 | ninguna | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Pathfinder | Bleeding Concoction | 438.192 | 4.421 | 2037 | 0 | ninguna | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Ritualist | Bleeding Concoction | 434.733 | 4.387 | 2072 | 0 | ninguna | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Martial Artist | Bleeding Concoction | 434.286 | 4.695 | 2100 | 130 | ninguna | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Lich | Bitter Dead | 431.534 | 5.952 | 2084 | 932 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Acolyte of Chayula | Spiral Volley | 418.411 | 3.962 | 1775 | 102 | Fanatic Bow | Poison III, Rageforged I, Heightened Charges, Hit and Run, Close Combat II |  cond. |
| Assassin | Bleeding Concoction | 405.700 | 4.575 | 2079 | 102 | ninguna | Withering Touch, Deep Cuts II, Concentrated Area, Pure Brutality, Heft |  |
| Invoker | Arohongui's Bloodmoon | 402.200 | 4.247 | 1754 | 242 | Ravenous Staff | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Witchhunter | Anchor Drop | 399.630 | 4.694 | 2119 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Gemling Legionnaire | Anchor Drop | 396.284 | 5.331 | 2381 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Rage I, Concentrated Area |  |
| Assassin | Bitter Dead | 389.980 | 4.911 | 2069 | 242 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Invoker | Bitter Dead | 381.471 | 4.995 | 2069 | 270 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Chronomancer | Bitter Dead | 375.978 | 5.377 | 2016 | 710 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Lich | Arohongui's Bloodmoon | 372.217 | 5.247 | 1804 | 856 | Ravenous Staff | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Elemental Focus |  |
| Infernalist | Bitter Dead | 370.507 | 5.782 | 2258 | 1274 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Disciple of Varashta | Bitter Dead | 366.758 | 6.699 | 2016 | 837 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Acolyte of Chayula | Explosive Concoction | 365.202 | 5.234 | 2037 | 186 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Blood Mage | Bitter Dead | 364.784 | 208054 | 2312 | 710 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  EHP? |
| Assassin | Arohongui's Bloodmoon | 364.175 | 4.247 | 1754 | 242 | Ravenous Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Stormweaver | Bitter Dead | 361.636 | 5.377 | 2016 | 710 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Titan | Falling Thunder | 358.469 | 4.797 | 2091 | 0 | Aegis Quarterstaff | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Inexorable Critical |  cond. |
| Invoker | Falling Thunder | 358.381 | 4.603 | 1775 | 214 | Aegis Quarterstaff | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Rage I |  cond. |
| Oracle | Bitter Dead | 356.396 | 4.929 | 2035 | 152 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Shaman | Arohongui's Bloodmoon | 354.670 | 4.481 | 1772 | 167 | Ravenous Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Tactician | Anchor Drop | 354.114 | 4.694 | 2119 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Acolyte of Chayula | Acidic Concoction | 353.314 | 4.977 | 2048 | 102 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Assassin | Anchor Drop | 352.002 | 4.739 | 2069 | 186 | Pointed Maul | Bleed II, Heavy Swing, Rage I, Pure Brutality, Concentrated Area |  |
| Titan | Bitter Dead | 350.154 | 5.674 | 2509 | 0 | Ravenous Staff | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Acolyte of Chayula | Snipe | 349.233 | 4.177 | 1796 | 186 | Fanatic Bow | Poison III, Window of Opportunity II, Bleed II, Rageforged I, Concentrated Area |  |

## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)

| Ascensión | Habilidad | DPS | EHP | Soportes |  |
|---|---|---|---|---|---|
| Acolyte of Chayula | Detonate Dead | 537.948 | 4.061 | Ferocity, Concentrated Area, Inexorable Critical, Poison III, Deliberation |  |
| Shaman | Detonate Dead | 482.892 | 4.497 | Ferocity, Rageforged I, Concentrated Area, Bleed III, Brutality II |  |
| Blood Mage | Detonate Dead | 460.448 | 208054 | Ferocity, Extraction, Inexorable Critical, Concentrated Area, Brutality II |  EHP? |
| Deadeye | Detonate Dead | 445.031 | 3.780 | Bleed II, Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality |  |
| Lich | Detonate Dead | 436.255 | 6.105 | Ferocity, Concentrated Area, Extraction, Deliberation, Inexorable Critical |  |
| Titan | Detonate Dead | 435.786 | 4.837 | Bleed III, Rageforged I, Ferocity, Concentrated Area, Inexorable Critical |  |
| Gemling Legionnaire | Detonate Dead | 416.089 | 4.132 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Pathfinder | Detonate Dead | 414.565 | 3.955 | Bleed II, Inexorable Critical, Concentrated Area, Pure Brutality, Ferocity |  |
| Oracle | Detonate Dead | 386.494 | 4.509 | Ferocity, Rageforged I, Concentrated Area, Brutality II, Bleed III |  |
| Assassin | Detonate Dead | 385.555 | 4.276 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Brutality II |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Titan | Anchor Drop | 2.736 | 466.863 | 5.859 |  |
| Acolyte of Chayula | Bitter Dead | 2.573 | 523.967 | 4.911 |  |
| Lich | Bitter Dead | 2.569 | 431.534 | 5.952 |  |
| Disciple of Varashta | Bitter Dead | 2.457 | 366.758 | 6.699 |  |
| Acolyte of Chayula | Falling Thunder | 2.387 | 527.632 | 4.525 |  cond. |
| Shaman | Bitter Dead | 2.273 | 464.112 | 4.897 |  |
| Acolyte of Chayula | Bleeding Concoction | 2.183 | 474.858 | 4.597 |  |
| Infernalist | Bitter Dead | 2.142 | 370.507 | 5.782 |  |
| Invoker | Bleeding Concoction | 2.115 | 452.478 | 4.675 |  |
| Gemling Legionnaire | Anchor Drop | 2.112 | 396.284 | 5.331 |  |
| Disciple of Varashta | Arohongui's Bloodmoon | 2.104 | 321.626 | 6.542 |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 2.052 | 483.173 | 4.247 |  |
| Martial Artist | Bleeding Concoction | 2.039 | 434.286 | 4.695 |  |
| Chronomancer | Bitter Dead | 2.022 | 375.978 | 5.377 |  |
| Titan | Bitter Dead | 1.987 | 350.154 | 5.674 |  |
| Amazon | Bleeding Concoction | 1.982 | 463.861 | 4.272 |  |
| Lich | Arohongui's Bloodmoon | 1.953 | 372.217 | 5.247 |  |
| Stormweaver | Bitter Dead | 1.945 | 361.636 | 5.377 |  |
| Titan | Molten Crash | 1.941 | 315.983 | 6.141 |  |
| Pathfinder | Bleeding Concoction | 1.937 | 438.192 | 4.421 |  |
| Pathfinder | Bleeding Concoction | 1.937 | 438.192 | 4.421 |  |
| Spirit Walker | Bleeding Concoction | 1.926 | 450.857 | 4.272 |  |
| Titan | Bleeding Concoction | 1.920 | 333.725 | 5.753 |  |
| Assassin | Bitter Dead | 1.915 | 389.980 | 4.911 |  |
| Acolyte of Chayula | Explosive Concoction | 1.911 | 365.202 | 5.234 |  |
| Ritualist | Bleeding Concoction | 1.907 | 434.733 | 4.387 |  |
| Invoker | Bitter Dead | 1.905 | 381.471 | 4.995 |  |
| Witchhunter | Anchor Drop | 1.876 | 399.630 | 4.694 |  |
| Deadeye | Bleeding Concoction | 1.865 | 439.466 | 4.243 |  |
| Assassin | Bleeding Concoction | 1.856 | 405.700 | 4.575 |  |
| Deadeye | Explosive Concoction | 1.819 | 332.152 | 5.477 |  |
| Acolyte of Chayula | Acidic Concoction | 1.758 | 353.314 | 4.977 |  |
| Oracle | Bitter Dead | 1.757 | 356.396 | 4.929 |  |
| Disciple of Varashta | Anchor Drop | 1.745 | 274.965 | 6.348 |  |
| Deadeye | Spiral Volley | 1.735 | 469.336 | 3.697 |  cond. |
| Titan | Fangs of Agnar | 1.734 | 317.501 | 5.460 |  |
| Pathfinder | Explosive Concoction | 1.721 | 293.503 | 5.864 |  |
| Pathfinder | Explosive Concoction | 1.721 | 293.503 | 5.864 |  |
| Gemling Legionnaire | Bleeding Concoction | 1.720 | 341.395 | 5.038 |  |
| Titan | Falling Thunder | 1.720 | 358.469 | 4.797 |  cond. |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | 322 | 537.948 | Detonate Dead | 527.632 | Falling Thunder | 2.573 | Bitter Dead |
| Shaman | 320 | 482.892 | Detonate Dead | 464.112 | Bitter Dead | 2.273 | Bitter Dead |
| Deadeye | 319 | 469.336 | Spiral Volley | 469.336 | Spiral Volley | 1.865 | Bleeding Concoction |
| Titan | 319 | 466.863 | Anchor Drop | 466.863 | Anchor Drop | 2.736 | Anchor Drop |
| Amazon | 320 | 463.861 | Bleeding Concoction | 463.861 | Bleeding Concoction | 1.982 | Bleeding Concoction |
| Blood Mage | 320 | 460.448 | Detonate Dead | 364.784 | Bitter Dead | — (EHP no fiable) |  |
| Invoker | 320 | 452.478 | Bleeding Concoction | 452.478 | Bleeding Concoction | 2.115 | Bleeding Concoction |
| Spirit Walker | 321 | 450.857 | Bleeding Concoction | 450.857 | Bleeding Concoction | 1.926 | Bleeding Concoction |
| Pathfinder | 324 | 438.192 | Bleeding Concoction | 438.192 | Bleeding Concoction | 1.937 | Bleeding Concoction |
| Lich | 319 | 436.255 | Detonate Dead | 431.534 | Bitter Dead | 2.663 | Detonate Dead |
| Ritualist | 319 | 434.733 | Bleeding Concoction | 434.733 | Bleeding Concoction | 1.907 | Bleeding Concoction |
| Martial Artist | 321 | 434.286 | Bleeding Concoction | 434.286 | Bleeding Concoction | 2.039 | Bleeding Concoction |
| Gemling Legionnaire | 319 | 416.089 | Detonate Dead | 396.284 | Anchor Drop | 2.112 | Anchor Drop |
| Assassin | 320 | 405.700 | Bleeding Concoction | 405.700 | Bleeding Concoction | 1.915 | Bitter Dead |
| Witchhunter | 319 | 399.630 | Anchor Drop | 399.630 | Anchor Drop | 1.876 | Anchor Drop |
| Oracle | 320 | 386.494 | Detonate Dead | 356.396 | Bitter Dead | 1.757 | Bitter Dead |
| Chronomancer | 319 | 375.978 | Bitter Dead | 375.978 | Bitter Dead | 2.022 | Bitter Dead |
| Infernalist | 320 | 370.507 | Bitter Dead | 370.507 | Bitter Dead | 2.142 | Bitter Dead |
| Disciple of Varashta | 322 | 366.758 | Bitter Dead | 366.758 | Bitter Dead | 2.543 | Detonate Dead |
| Stormweaver | 320 | 361.636 | Bitter Dead | 361.636 | Bitter Dead | 1.945 | Bitter Dead |
| Master at Arms | 229 | 356.566 | Detonate Dead | 310.112 | Bleeding Concoction | 1.629 | Explosive Concoction |
| Knight | 324 | 356.566 | Detonate Dead | 348.848 | Anchor Drop | 1.697 | Anchor Drop |
| Tactician | 320 | 356.566 | Detonate Dead | 354.114 | Anchor Drop | 1.662 | Anchor Drop |
| Infiltrator | 322 | 331.187 | Bleeding Concoction | 331.187 | Bleeding Concoction | 1.630 | Bitter Dead |
| Smith of Kitava | 321 | 324.783 | Detonate Dead | 287.167 | Anchor Drop | 1.512 | Anchor Drop |
| Warbringer | 320 | 324.546 | Detonate Dead | 279.893 | Anchor Drop | 1.427 | Anchor Drop |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Ritualist | Righteous Descent | 4,51 | 87.481 | 4.387 | Bleed II, Rageforged I, Concentrated Area, Inexorable Critical, Cooldown Recovery II |
| Acolyte of Chayula | Hand of Chayula | 3,96 | 57.043 | 3.962 | Poison III, Inexorable Critical, Concentrated Area, Rage I, Ferocity |
| Assassin | Dreamer's Path | 3,34 | 73.908 | 5.272 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Acolyte of Chayula | Explosive Transmutation | 3,29 | 13.549 | 4.847 | Poison III, Concentrated Area, Charge Inhibitor, Scouring Flame, Ignite III |
| Acolyte of Chayula | Wind Dancer | 3,28 | 27.868 | 4.177 | Poison III, Rageforged I, Concentrated Area, Bleed II, Brutality II |
| Acolyte of Chayula | Viper Strike | 2,98 | 216.734 | 4.012 | Withering Touch, Deadly Poison II, Rageforged I, Inexorable Critical, Concentrated Area |
| Titan | Shockwave Totem | 2,94 | 22.770 | 5.572 | Concentrated Area, Close Combat II, Fire Attunement, Fire Penetration II, Immolate |
| Acolyte of Chayula | Crushing Fear | 2,92 | 270.648 | 4.381 | Ferocity, Hit and Run, Concentrated Area, Rage I, Inexorable Critical |
| Deadeye | Detonate Living | 2,89 | 10.673 | 4.331 | Poison III, Bleed II, Inexorable Critical, Brutality II, Ferocity |
| Pathfinder | Detonate Living | 2,82 | 10.437 | 4.512 | Poison III, Bleed II, Inexorable Critical, Brutality II, Ferocity |
| Titan | Molten Crash | 2,80 | 315.983 | 6.141 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |
| Ritualist | Plasma Blast | 2,78 | 152.440 | 5.386 | Bleed III, Ferocity, Hit and Run, Rageforged I, Immolate |
| Amazon | Siege of Sands | 2,68 | 75.060 | 4.251 | Poison III, Bleed II, Rageforged I, Heavy Swing, Brutality II |
| Assassin | Wind Dancer | 2,63 | 22.380 | 4.177 | Poison III, Bleed II, Rageforged I, Brutality II, Concentrated Area |
| Pathfinder | Dreamer's Path | 2,62 | 57.966 | 5.054 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Deadeye | Dreamer's Path | 2,55 | 56.455 | 4.789 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Acolyte of Chayula | Bursting Fen Toad | 2,54 | 176.879 | 4.490 | Rageforged I, Withering Touch, Concentrated Area, Deadly Poison II, Swift Affliction II |
| Ritualist | Explosive Grenade | 2,54 | 45.179 | 4.690 | Bleed III, Rageforged I, Concentrated Area, Fire Attunement, Deliberation |
| Titan | Thunderous Impact | 2,53 | 72.655 | 4.503 | Rageforged I, Elemental Penetration, Immolate, Concentrated Area, Lightning Mastery |
| Lich | Apocalypse | 2,48 | 25.623 | 5.533 | Poison III, Withering Touch, Concentrated Area, Scouring Flame, Ignite III |
| Deadeye | Spiral Volley | 2,48 | 469.336 | 3.697 | Poison III, Rageforged I, Bleed II, Brutality II, Heightened Charges |
| Acolyte of Chayula | Hollow Resonance | 2,47 | 56.755 | 4.630 | Poison III, Bleed II, Rageforged I, Concentrated Area, Brutality II |
| Titan | Volcanic Fissure | 2,44 | 47.110 | 5.627 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |
| Infiltrator | Dreamer's Path | 2,43 | 53.776 | 5.287 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Titan | Thunderous Leap | 2,42 | 40.170 | 5.003 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Fire Attunement |
| Acolyte of Chayula | Rending Dash | 2,42 | 32.476 | 4.696 | Poison III, Rageforged I, Concentrated Area, Heavy Swing, Bleed IV |
| Spirit Walker | Dreamer's Path | 2,41 | 53.347 | 4.879 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Blood Mage | Apocalypse | 2,41 | 24.887 | 208054 | Poison III, Withering Touch, Concentrated Area, Ignite III, Scouring Flame |
| Titan | Disengage | 2,37 | 107.621 | 4.899 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |
| Acolyte of Chayula | Glacial Cascade | 2,37 | 78.670 | 4.572 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Deliberation |
| Ritualist | Dreamer's Path | 2,33 | 51.574 | 5.012 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Titan | Ancestral Cry | 2,32 | 49.998 | 5.627 | Fire Penetration II, Rage I, Concentrated Area, Elemental Armament II, Fire Attunement |
| Amazon | Dreamer's Path | 2,32 | 51.230 | 4.933 | Poison III, Considered Casting, Extraction, Controlled Destruction, Brutality II |
| Acolyte of Chayula | Mountain's Wake | 2,31 | 75.199 | 4.528 | Poison III, Rageforged I, Concentrated Area, Physical Mastery, Close Combat II |
| Amazon | Wind Dancer | 2,31 | 19.652 | 3.777 | Poison III, Rageforged I, Bleed II, Brutality II, Concentrated Area |
| Acolyte of Chayula | Gathering Storm | 2,31 | 154.392 | 4.413 | Window of Opportunity II, Ferocity, Hit and Run, Concentrated Area, Rage I |
| Acolyte of Chayula | Apocalypse | 2,30 | 23.791 | 4.869 | Poison III, Withering Touch, Concentrated Area, Swift Affliction I, Ignite III |
| Acolyte of Chayula | Righteous Descent | 2,28 | 44.252 | 4.448 | Poison III, Cooldown Recovery II, Rageforged I, Concentrated Area, Aftershock II |
| Acolyte of Chayula | Earthrend | 2,28 | 18.443 | 5.232 | Ferocity, Hit and Run, Concentrated Area, Rage I, Deliberation |
| Lich | Wardbound Minions | 2,27 | 13.527 | 8.176 | Elemental Penetration, Feeding Frenzy II, Concentrated Area, Deliberation, Cold Attunement |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 537.948 | 1,51 | 4.061 | 2.185 | Ferocity, Concentrated Area, Inexorable Critical, Poison III, Deliberation |  |
| Falling Thunder | 527.632 | 2,02 | 4.525 | 2.387 | Ferocity, Hit and Run, Aftershock II, Rage I, Inexorable Critical |  cond. |
| Bitter Dead | 523.967 | 1,64 | 4.911 | 2.573 | Ferocity, Concentrated Area, Controlled Destruction, Deliberation, Cold Mastery |  |
| Arohongui's Bloodmoon | 483.173 | 1,63 | 4.247 | 2.052 | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Elemental Focus |  |
| Bleeding Concoction | 474.858 | 1,53 | 4.597 | 2.183 | Rageforged I, Withering Touch, Concentrated Area, Heft, Brutality II |  |
| Spiral Volley | 418.411 | 2,21 | 3.962 | 1.658 | Poison III, Rageforged I, Heightened Charges, Hit and Run, Close Combat II |  cond. |
| Explosive Concoction | 365.202 | 1,60 | 5.234 | 1.911 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Acidic Concoction | 353.314 | 1,75 | 4.977 | 1.758 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Snipe | 349.233 | 1,91 | 4.177 | 1.459 | Poison III, Window of Opportunity II, Bleed II, Rageforged I, Concentrated Area |  |
| Void Illusion | 348.395 | 1,53 | 4.587 | 1.598 | Poison III, Bleed II, Concentrated Area, Brutality II, Close Combat II |  |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 463.861 | 1,50 | 4.272 | 1.982 | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Falling Thunder | 311.784 | 1,19 | 4.448 | 1.387 | Ferocity, Hit and Run, Aftershock II, Rage I, Inexorable Critical |  cond. |
| Spiral Volley | 300.488 | 1,59 | 3.777 | 1.135 | Poison III, Rageforged I, Bleed II, Heightened Charges, Brutality II |  cond. |
| Void Illusion | 293.871 | 1,29 | 4.208 | 1.237 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Anchor Drop | 281.008 | 0,97 | 4.448 | 1.250 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Explosive Concoction | 278.331 | 1,22 | 5.288 | 1.472 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Detonate Dead | 272.389 | 0,76 | 3.861 | 1.052 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Bitter Dead | 245.195 | 0,77 | 4.796 | 1.176 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Hammer of the Gods | 234.110 | 1,13 | 4.229 | 990 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Eviscerate | 206.637 | 1,08 | 4.408 | 911 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 405.700 | 1,31 | 4.575 | 1.856 | Withering Touch, Deep Cuts II, Concentrated Area, Pure Brutality, Heft |  |
| Bitter Dead | 389.980 | 1,22 | 4.911 | 1.915 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 385.555 | 1,08 | 4.276 | 1.649 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Brutality II |  |
| Arohongui's Bloodmoon | 364.175 | 1,23 | 4.247 | 1.547 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Anchor Drop | 352.002 | 1,22 | 4.739 | 1.668 | Bleed II, Heavy Swing, Rage I, Pure Brutality, Concentrated Area |  |
| Falling Thunder | 316.241 | 1,21 | 4.525 | 1.431 | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Rage I |  cond. |
| Spiral Volley | 302.236 | 1,60 | 3.962 | 1.197 | Poison III, Rageforged I, Heightened Charges, Brutality II, Bleed II |  cond. |
| Void Illusion | 296.772 | 1,30 | 4.587 | 1.361 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Snipe | 280.095 | 1,53 | 4.177 | 1.170 | Poison III, Bleed II, Window of Opportunity II, Rageforged I, Brutality II |  |
| Hammer of the Gods | 272.795 | 1,32 | 4.587 | 1.251 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 460.448 | 1,29 | 208054 | 95.798 | Ferocity, Extraction, Inexorable Critical, Concentrated Area, Brutality II |  EHP? |
| Bitter Dead | 364.784 | 1,14 | 208054 | 75.895 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  EHP? |
| Arohongui's Bloodmoon | 338.899 | 1,14 | 208054 | 70.509 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  EHP? |
| Falling Thunder | 239.423 | 0,91 | 208054 | 49.813 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Rage I |  EHP? cond. |
| Eviscerate | 153.308 | 0,80 | 208054 | 31.896 | Rageforged I, Bleed IV, Bloodlust, Pure Brutality, Heavy Swing |  EHP? cond. |
| Acidic Concoction | 152.561 | 0,75 | 208054 | 31.741 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  EHP? |
| Explosive Concoction | 146.445 | 0,64 | 208054 | 30.469 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  EHP? |
| Bleeding Concoction | 133.652 | 0,43 | 208054 | 27.807 | Rageforged I, Concentrated Area, Pure Brutality, Ferocity, Hit and Run |  EHP? |
| Bloodstalker | 123.997 | 0,98 | 208054 | 25.798 | Bleed II, Rageforged I, Pure Brutality, Heft, Deliberation |  EHP? |
| Anchor Drop | 119.118 | 0,41 | 208054 | 24.783 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bitter Dead | 375.978 | 1,17 | 5.377 | 2.022 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 346.998 | 0,97 | 5.574 | 1.934 | Ferocity, Extraction, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 330.216 | 1,11 | 4.721 | 1.559 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Anchor Drop | 283.921 | 0,98 | 5.129 | 1.456 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Explosive Concoction | 225.900 | 0,99 | 5.296 | 1.196 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 207.999 | 1,03 | 5.357 | 1.114 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 206.725 | 0,67 | 5.084 | 1.051 | Withering Touch, Concentrated Area, Pure Brutality, Deep Cuts II, Heft |  |
| Falling Thunder | 206.525 | 0,79 | 4.520 | 933 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Elemental Armament II |  cond. |
| Spiral Volley | 191.498 | 1,01 | 4.560 | 873 | Poison III, Rageforged I, Heightened Charges, Brutality II, Bleed II |  cond. |
| Eviscerate | 188.740 | 0,99 | 5.566 | 1.051 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Spiral Volley | 469.336 | 2,48 | 3.697 | 1.735 | Poison III, Rageforged I, Bleed II, Brutality II, Heightened Charges |  cond. |
| Detonate Dead | 445.031 | 1,25 | 3.780 | 1.682 | Bleed II, Ferocity, Inexorable Critical, Concentrated Area, Pure Brutality |  |
| Bleeding Concoction | 439.466 | 1,42 | 4.243 | 1.865 | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Explosive Concoction | 332.152 | 1,46 | 5.477 | 1.819 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Falling Thunder | 322.480 | 1,23 | 4.474 | 1.443 | Ferocity, Hit and Run, Aftershock II, Rage I, Elemental Armament II |  cond. |
| Anchor Drop | 302.648 | 1,05 | 4.331 | 1.311 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Bitter Dead | 275.042 | 0,86 | 4.783 | 1.315 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Void Illusion | 266.599 | 1,17 | 4.441 | 1.184 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Bloodstalker | 264.022 | 2,08 | 4.320 | 1.141 | Bleed II, Rageforged I, Pure Brutality, Heft, Deliberation |  |
| Eviscerate | 239.795 | 1,25 | 4.540 | 1.089 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bitter Dead | 366.758 | 1,15 | 6.699 | 2.457 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 339.279 | 0,95 | 7.495 | 2.543 | Ferocity, Extraction, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 321.626 | 1,09 | 6.542 | 2.104 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Anchor Drop | 274.965 | 0,95 | 6.348 | 1.745 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Explosive Concoction | 219.351 | 0,96 | 6.398 | 1.403 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 204.046 | 0,66 | 6.197 | 1.264 | Withering Touch, Concentrated Area, Pure Brutality, Deep Cuts II, Heft |  |
| Acidic Concoction | 202.264 | 1,00 | 6.459 | 1.306 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Falling Thunder | 200.708 | 0,77 | 5.605 | 1.125 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Elemental Armament II |  cond. |
| Spiral Volley | 189.361 | 1,00 | 5.674 | 1.074 | Poison III, Rageforged I, Heightened Charges, Brutality II, Bleed II |  cond. |
| Eviscerate | 185.044 | 0,97 | 6.324 | 1.170 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 416.089 | 1,17 | 4.132 | 1.719 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 396.284 | 1,37 | 5.331 | 2.112 | Bleed II, Heavy Swing, Pure Brutality, Rage I, Concentrated Area |  |
| Bleeding Concoction | 341.395 | 1,10 | 5.038 | 1.720 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Deep Cuts II |  |
| Bloodstalker | 267.264 | 2,11 | 5.139 | 1.373 | Bleed II, Rageforged I, Brutality II, Heft, Deliberation |  |
| Falling Thunder | 260.656 | 1,00 | 4.413 | 1.150 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Lightning Attunement |  cond. |
| Acidic Concoction | 222.883 | 1,10 | 5.564 | 1.240 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Hammer of the Gods | 206.358 | 1,00 | 5.222 | 1.078 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Arohongui's Bloodmoon | 193.727 | 0,65 | 3.892 | 754 | Ferocity, Extraction, Concentrated Area, Inexorable Critical, Deliberation |  |
| Fangs of Agnar | 192.504 | 1,21 | 5.005 | 964 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Bitter Dead | 190.067 | 0,59 | 5.831 | 1.108 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bitter Dead | 370.507 | 1,16 | 5.782 | 2.142 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 351.219 | 0,99 | 6.088 | 2.138 | Ferocity, Extraction, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 316.247 | 1,07 | 5.042 | 1.594 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Falling Thunder | 246.848 | 0,94 | 4.663 | 1.151 | Ferocity, Hit and Run, Aftershock II, Elemental Penetration, Rage I |  cond. |
| Acidic Concoction | 160.187 | 0,79 | 5.305 | 850 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Explosive Concoction | 153.141 | 0,67 | 5.715 | 875 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Eviscerate | 150.061 | 0,78 | 6.307 | 946 | Rageforged I, Bleed IV, Bloodlust, Pure Brutality, Heavy Swing |  cond. |
| Bleeding Concoction | 130.872 | 0,42 | 5.254 | 688 | Rageforged I, Concentrated Area, Pure Brutality, Ferocity, Hit and Run |  |
| Anchor Drop | 121.705 | 0,42 | 7.358 | 896 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  |
| Bloodstalker | 121.568 | 0,96 | 4.562 | 555 | Bleed II, Rageforged I, Pure Brutality, Heft, Deliberation |  |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 331.187 | 1,07 | 4.589 | 1.520 | Withering Touch, Deep Cuts II, Concentrated Area, Pure Brutality, Heft |  |
| Anchor Drop | 331.009 | 1,15 | 4.754 | 1.574 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Bitter Dead | 330.909 | 1,03 | 4.926 | 1.630 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 317.572 | 0,89 | 4.291 | 1.363 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Brutality II |  |
| Arohongui's Bloodmoon | 299.272 | 1,01 | 4.261 | 1.275 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Falling Thunder | 263.032 | 1,00 | 4.539 | 1.194 | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Rage I |  cond. |
| Void Illusion | 227.637 | 1,00 | 4.601 | 1.047 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Spiral Volley | 223.085 | 1,18 | 3.976 | 887 | Poison III, Rageforged I, Heightened Charges, Brutality II, Bleed II |  cond. |
| Snipe | 212.596 | 1,16 | 4.191 | 891 | Poison III, Bleed II, Window of Opportunity II, Rageforged I, Brutality II |  |
| Hammer of the Gods | 208.069 | 1,01 | 4.601 | 957 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 452.478 | 1,46 | 4.675 | 2.115 | Withering Touch, Rageforged I, Deep Cuts II, Concentrated Area, Pure Brutality |  |
| Arohongui's Bloodmoon | 402.200 | 1,36 | 4.247 | 1.708 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Bitter Dead | 381.471 | 1,19 | 4.995 | 1.905 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Falling Thunder | 358.381 | 1,37 | 4.603 | 1.650 | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Rage I |  cond. |
| Detonate Dead | 342.658 | 0,96 | 4.134 | 1.416 | Bleed III, Concentrated Area, Ferocity, Inexorable Critical, Brutality II |  |
| Anchor Drop | 324.510 | 1,12 | 4.797 | 1.557 | Bleed II, Heavy Swing, Concentrated Area, Rage I, Pure Brutality |  |
| Spiral Volley | 261.753 | 1,38 | 4.032 | 1.055 | Poison III, Rageforged I, Heightened Charges, Bleed II, Brutality II |  cond. |
| Void Illusion | 261.088 | 1,15 | 4.666 | 1.218 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Explosive Concoction | 237.985 | 1,04 | 5.234 | 1.246 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Acidic Concoction | 234.156 | 1,16 | 4.977 | 1.165 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 356.566 | 1,00 | 4.120 | 1.469 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 348.848 | 1,21 | 4.865 | 1.697 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Bleeding Concoction | 300.700 | 0,97 | 4.756 | 1.430 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Deep Cuts II |  |
| Explosive Concoction | 282.706 | 1,24 | 5.157 | 1.458 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Bloodstalker | 247.052 | 1,95 | 4.679 | 1.156 | Bleed II, Rageforged I, Brutality II, Heft, Deliberation |  |
| Void Illusion | 246.232 | 1,08 | 4.750 | 1.170 | Bleed III, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Acidic Concoction | 237.456 | 1,17 | 5.194 | 1.233 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Hammer of the Gods | 218.719 | 1,06 | 4.772 | 1.044 | Bleed II, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Falling Thunder | 215.291 | 0,82 | 4.228 | 910 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Elemental Armament II |  cond. |
| Bitter Dead | 178.848 | 0,56 | 5.181 | 927 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 436.255 | 1,22 | 6.105 | 2.663 | Ferocity, Concentrated Area, Extraction, Deliberation, Inexorable Critical |  |
| Bitter Dead | 431.534 | 1,35 | 5.952 | 2.569 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 372.217 | 1,26 | 5.247 | 1.953 | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Elemental Focus |  |
| Falling Thunder | 299.796 | 1,14 | 5.193 | 1.557 | Ferocity, Hit and Run, Aftershock II, Rage I, Elemental Penetration |  cond. |
| Acidic Concoction | 186.334 | 0,92 | 5.851 | 1.090 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Explosive Concoction | 183.354 | 0,80 | 6.033 | 1.106 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Fangs of Agnar | 152.175 | 0,96 | 5.839 | 889 | Ferocity, Hit and Run, Aftershock II, Concentrated Area, Rage I |  |
| Eviscerate | 150.061 | 0,78 | 6.311 | 947 | Rageforged I, Bleed IV, Bloodlust, Pure Brutality, Heavy Swing |  cond. |
| Bleeding Concoction | 130.872 | 0,42 | 5.813 | 761 | Rageforged I, Concentrated Area, Pure Brutality, Ferocity, Hit and Run |  |
| Tear Through Reality | 125.756 | 1,46 | 5.849 | 736 | Scouring Flame, Withering Touch, Inexorable Critical, Rageforged I, Concentrated Area |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 434.286 | 1,40 | 4.695 | 2.039 | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Detonate Dead | 318.626 | 0,89 | 4.154 | 1.324 | Bleed III, Concentrated Area, Ferocity, Pure Brutality, Inexorable Critical |  |
| Anchor Drop | 317.342 | 1,10 | 4.820 | 1.530 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Bitter Dead | 309.563 | 0,97 | 5.016 | 1.553 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Arohongui's Bloodmoon | 303.597 | 1,02 | 4.344 | 1.319 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Falling Thunder | 286.928 | 1,10 | 4.627 | 1.327 | Elemental Penetration, Ferocity, Hit and Run, Aftershock II, Rage I |  cond. |
| Spiral Volley | 256.538 | 1,35 | 4.053 | 1.040 | Poison III, Rageforged I, Bleed II, Heightened Charges, Brutality II |  cond. |
| Void Illusion | 254.485 | 1,12 | 4.689 | 1.193 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Hammer of the Gods | 224.727 | 1,09 | 4.689 | 1.054 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Snipe | 223.448 | 1,22 | 4.272 | 955 | Poison III, Bleed II, Window of Opportunity II, Rageforged I, Brutality II |  |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 356.566 | 1,00 | 4.075 | 1.453 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Bleeding Concoction | 310.112 | 1,00 | 5.145 | 1.596 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Deep Cuts II |  |
| Explosive Concoction | 293.183 | 1,29 | 5.557 | 1.629 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Void Illusion | 254.845 | 1,12 | 5.135 | 1.309 | Bleed III, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Bloodstalker | 254.581 | 2,01 | 5.065 | 1.289 | Bleed II, Rageforged I, Brutality II, Heft, Deliberation |  |
| Acidic Concoction | 246.956 | 1,22 | 5.598 | 1.382 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Falling Thunder | 223.301 | 0,85 | 4.633 | 1.035 | Ferocity, Hit and Run, Aftershock II, Rageforged I, Elemental Armament II |  cond. |
| Fangs of Agnar | 180.155 | 1,14 | 5.020 | 904 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Bitter Dead | 178.848 | 0,56 | 5.260 | 941 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Eviscerate | 164.992 | 0,86 | 4.625 | 763 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 386.494 | 1,08 | 4.509 | 1.743 | Ferocity, Rageforged I, Concentrated Area, Brutality II, Bleed III |  |
| Bitter Dead | 356.396 | 1,11 | 4.929 | 1.757 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 293.441 | 0,99 | 4.508 | 1.323 | Ferocity, Extraction, Inexorable Critical, Concentrated Area, Deliberation |  |
| Anchor Drop | 265.418 | 0,92 | 5.226 | 1.387 | Bleed III, Rageforged I, Heavy Swing, Concentrated Area, Pure Brutality |  |
| Acidic Concoction | 245.854 | 1,22 | 5.098 | 1.253 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Explosive Concoction | 242.915 | 1,07 | 5.034 | 1.223 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Falling Thunder | 218.364 | 0,83 | 4.401 | 961 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Immolate |  cond. |
| Eviscerate | 209.654 | 1,10 | 5.034 | 1.055 | Rageforged I, Bleed IV, Bloodlust, Pure Brutality, Heavy Swing |  cond. |
| Fangs of Agnar | 202.032 | 1,27 | 4.991 | 1.008 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Aftershock II |  |
| Molten Crash | 171.276 | 1,52 | 5.447 | 933 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Elemental Armament II |  |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 438.192 | 1,41 | 4.421 | 1.937 | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Bleeding Concoction | 438.192 | 1,41 | 4.421 | 1.937 | Withering Touch, Rageforged I, Concentrated Area, Pure Brutality, Deep Cuts II |  |
| Detonate Dead | 414.565 | 1,16 | 3.955 | 1.640 | Bleed II, Inexorable Critical, Concentrated Area, Pure Brutality, Ferocity |  |
| Void Illusion | 306.843 | 1,35 | 4.687 | 1.438 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Anchor Drop | 302.648 | 1,05 | 4.512 | 1.365 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Spiral Volley | 300.767 | 1,59 | 3.852 | 1.159 | Poison III, Rageforged I, Bleed II, Heightened Charges, Brutality II |  cond. |
| Explosive Concoction | 293.503 | 1,29 | 5.864 | 1.721 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Explosive Concoction | 293.503 | 1,29 | 5.864 | 1.721 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Falling Thunder | 283.022 | 1,08 | 4.768 | 1.350 | Ferocity, Hit and Run, Aftershock II, Rage I, Elemental Armament II |  cond. |
| Bloodstalker | 263.628 | 2,08 | 4.591 | 1.210 | Bleed II, Rageforged I, Pure Brutality, Heft, Deliberation |  |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 434.733 | 1,40 | 4.387 | 1.907 | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Void Illusion | 287.468 | 1,26 | 4.321 | 1.242 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Anchor Drop | 286.678 | 0,99 | 4.520 | 1.296 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Spiral Volley | 285.210 | 1,51 | 3.877 | 1.106 | Poison III, Bleed II, Rageforged I, Heightened Charges, Brutality II |  cond. |
| Detonate Dead | 270.245 | 0,76 | 3.962 | 1.071 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Falling Thunder | 267.308 | 1,02 | 4.567 | 1.221 | Ferocity, Hit and Run, Aftershock II, Rage I, Elemental Armament II |  cond. |
| Explosive Concoction | 259.080 | 1,14 | 5.428 | 1.406 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Hammer of the Gods | 230.489 | 1,12 | 4.344 | 1.001 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Bitter Dead | 226.544 | 0,71 | 4.926 | 1.116 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Snipe | 196.545 | 1,08 | 4.105 | 807 | Poison III, Bleed II, Window of Opportunity II, Rageforged I, Brutality II |  |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 482.892 | 1,35 | 4.497 | 2.172 | Ferocity, Rageforged I, Concentrated Area, Bleed III, Brutality II |  |
| Bitter Dead | 464.112 | 1,45 | 4.897 | 2.273 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Arohongui's Bloodmoon | 354.670 | 1,20 | 4.481 | 1.589 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Acidic Concoction | 297.720 | 1,47 | 5.064 | 1.508 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Explosive Concoction | 295.455 | 1,30 | 5.000 | 1.477 | Ferocity, Hit and Run, Rageforged I, Elemental Penetration, Concentrated Area |  |
| Anchor Drop | 285.982 | 0,99 | 5.191 | 1.485 | Bleed III, Rageforged I, Heavy Swing, Concentrated Area, Pure Brutality |  |
| Falling Thunder | 270.627 | 1,03 | 4.374 | 1.184 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Elemental Armament II |  cond. |
| Eviscerate | 228.661 | 1,19 | 5.000 | 1.143 | Rageforged I, Bleed IV, Bloodlust, Pure Brutality, Heavy Swing |  cond. |
| Fangs of Agnar | 219.264 | 1,38 | 4.958 | 1.087 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Aftershock II |  |
| Molten Crash | 200.360 | 1,77 | 5.408 | 1.084 | Ferocity, Hit and Run, Rageforged I, Concentrated Area, Elemental Armament II |  |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 324.783 | 0,91 | 4.400 | 1.429 | Bleed III, Rageforged I, Ferocity, Concentrated Area, Brutality II |  |
| Anchor Drop | 287.167 | 1,00 | 5.267 | 1.512 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  |
| Bitter Dead | 237.582 | 0,74 | 5.124 | 1.217 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Bleeding Concoction | 210.010 | 0,68 | 5.198 | 1.092 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 208.909 | 0,92 | 5.160 | 1.078 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Acidic Concoction | 202.618 | 1,00 | 5.276 | 1.069 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Arohongui's Bloodmoon | 198.403 | 0,67 | 4.312 | 855 | Ferocity, Concentrated Area, Extraction, Inexorable Critical, Deliberation |  |
| Falling Thunder | 189.435 | 0,72 | 4.383 | 830 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Aftershock II |  cond. |
| Molten Crash | 187.407 | 1,66 | 5.572 | 1.044 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Fangs of Agnar | 177.598 | 1,12 | 4.938 | 877 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 450.857 | 1,45 | 4.272 | 1.926 | Withering Touch, Rageforged I, Deep Cuts II, Pure Brutality, Concentrated Area |  |
| Spiral Volley | 298.013 | 1,57 | 3.777 | 1.126 | Poison III, Rageforged I, Bleed II, Heightened Charges, Brutality II |  cond. |
| Void Illusion | 289.554 | 1,27 | 4.208 | 1.218 | Bleed II, Poison III, Concentrated Area, Brutality II, Heft |  |
| Anchor Drop | 288.566 | 1,00 | 4.401 | 1.270 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Falling Thunder | 283.118 | 1,08 | 4.448 | 1.259 | Ferocity, Hit and Run, Aftershock II, Rage I, Elemental Armament II |  cond. |
| Explosive Concoction | 272.684 | 1,20 | 5.288 | 1.442 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Detonate Dead | 272.556 | 0,76 | 3.861 | 1.052 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Inexorable Critical |  |
| Bitter Dead | 233.078 | 0,73 | 4.796 | 1.118 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Hammer of the Gods | 232.130 | 1,12 | 4.229 | 982 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Snipe | 205.046 | 1,12 | 4.000 | 820 | Poison III, Bleed II, Window of Opportunity II, Rageforged I, Brutality II |  |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bitter Dead | 361.636 | 1,13 | 5.377 | 1.945 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 347.959 | 0,98 | 5.574 | 1.939 | Ferocity, Extraction, Concentrated Area, Inexorable Critical, Brutality II |  |
| Arohongui's Bloodmoon | 335.775 | 1,13 | 4.721 | 1.585 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Anchor Drop | 274.965 | 0,95 | 5.129 | 1.410 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Explosive Concoction | 219.351 | 0,96 | 5.296 | 1.162 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 204.046 | 0,66 | 5.084 | 1.037 | Withering Touch, Concentrated Area, Pure Brutality, Deep Cuts II, Heft |  |
| Acidic Concoction | 202.264 | 1,00 | 5.357 | 1.083 | Rageforged I, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Falling Thunder | 200.708 | 0,77 | 4.520 | 907 | Ferocity, Hit and Run, Rageforged I, Aftershock II, Elemental Armament II |  cond. |
| Spiral Volley | 189.361 | 1,00 | 4.560 | 864 | Poison III, Rageforged I, Heightened Charges, Brutality II, Bleed II |  cond. |
| Eviscerate | 185.044 | 0,97 | 5.566 | 1.030 | Bleed IV, Bloodlust, Pure Brutality, Rage I, Heavy Swing |  cond. |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 356.566 | 1,00 | 3.993 | 1.424 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 354.114 | 1,23 | 4.694 | 1.662 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Bleeding Concoction | 290.559 | 0,94 | 4.539 | 1.319 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Deep Cuts II |  |
| Bloodstalker | 237.920 | 1,88 | 4.580 | 1.090 | Bleed II, Rageforged I, Brutality II, Heft, Deliberation |  |
| Falling Thunder | 209.930 | 0,80 | 4.098 | 860 | Ferocity, Hit and Run, Aftershock II, Rageforged I, Elemental Armament II |  cond. |
| Acidic Concoction | 190.447 | 0,94 | 4.864 | 926 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Hammer of the Gods | 185.216 | 0,90 | 4.625 | 857 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Bitter Dead | 178.848 | 0,56 | 5.089 | 910 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Fangs of Agnar | 159.572 | 1,01 | 4.950 | 790 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Spiral Volley | 156.987 | 0,83 | 4.037 | 634 | Bleed II, Brutality II, Rageforged I, Heightened Charges, Poison III |  cond. |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Anchor Drop | 466.863 | 1,62 | 5.859 | 2.736 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  |
| Detonate Dead | 435.786 | 1,22 | 4.837 | 2.108 | Bleed III, Rageforged I, Ferocity, Concentrated Area, Inexorable Critical |  |
| Falling Thunder | 358.469 | 1,37 | 4.797 | 1.720 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Inexorable Critical |  cond. |
| Bitter Dead | 350.154 | 1,09 | 5.674 | 1.987 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Bleeding Concoction | 333.725 | 1,08 | 5.753 | 1.920 | Withering Touch, Rageforged I, Concentrated Area, Inexorable Critical, Brutality II |  |
| Fangs of Agnar | 317.501 | 2,00 | 5.460 | 1.734 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Inexorable Critical |  |
| Molten Crash | 315.983 | 2,80 | 6.141 | 1.941 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Arohongui's Bloodmoon | 304.276 | 1,03 | 4.742 | 1.443 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Explosive Concoction | 282.793 | 1,24 | 5.767 | 1.631 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Acidic Concoction | 268.005 | 1,33 | 5.900 | 1.581 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 324.546 | 0,91 | 4.265 | 1.384 | Bleed III, Rageforged I, Ferocity, Concentrated Area, Brutality II |  |
| Anchor Drop | 279.893 | 0,97 | 5.098 | 1.427 | Bleed III, Heavy Swing, Rageforged I, Concentrated Area, Pure Brutality |  |
| Bitter Dead | 236.835 | 0,74 | 4.936 | 1.169 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Bleeding Concoction | 210.010 | 0,68 | 5.006 | 1.051 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 202.483 | 0,89 | 4.994 | 1.011 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Arohongui's Bloodmoon | 197.856 | 0,67 | 4.186 | 828 | Ferocity, Concentrated Area, Extraction, Inexorable Critical, Deliberation |  |
| Acidic Concoction | 196.247 | 0,97 | 5.103 | 1.002 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Falling Thunder | 188.580 | 0,72 | 4.249 | 801 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Aftershock II |  cond. |
| Molten Crash | 178.751 | 1,58 | 5.445 | 973 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Fangs of Agnar | 171.587 | 1,08 | 4.787 | 821 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Anchor Drop | 399.630 | 1,38 | 4.694 | 1.876 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Rage I |  |
| Detonate Dead | 375.332 | 1,05 | 4.450 | 1.670 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Bleeding Concoction | 305.851 | 0,99 | 4.967 | 1.519 | Withering Touch, Rageforged I, Concentrated Area, Brutality II, Deep Cuts II |  |
| Bloodstalker | 250.442 | 1,98 | 5.013 | 1.255 | Bleed II, Rageforged I, Brutality II, Heft, Deliberation |  |
| Falling Thunder | 220.979 | 0,84 | 4.555 | 1.007 | Ferocity, Hit and Run, Aftershock II, Rageforged I, Elemental Armament II |  cond. |
| Acidic Concoction | 200.470 | 0,99 | 5.313 | 1.065 | Fire Penetration II, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Hammer of the Gods | 194.965 | 0,94 | 5.063 | 987 | Bleed III, Brutality II, Concentrated Area, Rage I, Poison III |  cond. |
| Bitter Dead | 188.261 | 0,59 | 5.603 | 1.055 | Ferocity, Concentrated Area, Controlled Destruction, Elemental Focus, Deliberation |  |
| Fangs of Agnar | 167.970 | 1,06 | 5.457 | 917 | Elemental Penetration, Ferocity, Hit and Run, Rageforged I, Concentrated Area |  |
| Spiral Volley | 165.249 | 0,87 | 4.485 | 741 | Bleed II, Brutality II, Rageforged I, Heightened Charges, Poison III |  cond. |

