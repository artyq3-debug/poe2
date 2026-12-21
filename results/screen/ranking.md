# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **4894 de 4951** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 5912. Habilidades sin daño propio (auras, buffs, etc.): 229.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | Acidic Concoction | 760.846 | 5.060 | 2145 | 186 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Deadeye | Acidic Concoction | 553.471 | 4.963 | 2123 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Pathfinder | Acidic Concoction | 501.683 | 4.963 | 2123 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Pathfinder | Acidic Concoction | 501.683 | 5.305 | 2123 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Assassin | Acidic Concoction | 485.889 | 4.896 | 2145 | 186 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Spirit Walker | Acidic Concoction | 425.181 | 4.788 | 2090 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Amazon | Acidic Concoction | 420.428 | 4.788 | 2090 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Martial Artist | Acidic Concoction | 416.153 | 5.170 | 2156 | 214 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Invoker | Acidic Concoction | 409.221 | 5.147 | 2145 | 214 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Ritualist | Acidic Concoction | 406.629 | 4.483 | 2148 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Infiltrator | Acidic Concoction | 390.379 | 4.910 | 2145 | 186 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Master at Arms | Acidic Concoction | 371.249 | 5.611 | 2341 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Acolyte of Chayula | Explosive Concoction | 369.978 | 5.397 | 2145 | 186 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Knight | Acidic Concoction | 353.230 | 5.157 | 2121 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 326.947 | 4.375 | 1815 | 242 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Elemental Focus |  |
| Infernalist | Arohongui's Bloodmoon | 315.449 | 6.497 | 1865 | 1880 | Permafrost Staff | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Chronomancer | Acidic Concoction | 306.077 | 5.340 | 2178 | 539 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Stormweaver | Acidic Concoction | 298.767 | 5.340 | 2178 | 539 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Disciple of Varashta | Acidic Concoction | 298.767 | 6.454 | 2178 | 674 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Invoker | Arohongui's Bloodmoon | 288.683 | 4.375 | 1815 | 242 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Assassin | Arohongui's Bloodmoon | 271.392 | 4.375 | 1815 | 242 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Stormweaver | Arohongui's Bloodmoon | 253.750 | 5.801 | 1724 | 1216 | Permafrost Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Acolyte of Chayula | Shattering Concoction | 249.316 | 5.321 | 2112 | 186 | ninguna | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |  |
| Assassin | Hammer of the Gods | 246.843 | 4.692 | 2046 | 186 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Deadeye | Explosive Concoction | 245.048 | 5.707 | 2156 | 0 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Lich | Arohongui's Bloodmoon | 243.395 | 6.449 | 1771 | 1496 | Permafrost Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Titan | Arohongui's Bloodmoon | 238.512 | 5.100 | 2219 | 0 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Elemental Penetration |  |
| Invoker | Explosive Concoction | 237.358 | 5.397 | 2145 | 186 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Assassin | Explosive Concoction | 235.721 | 5.397 | 2145 | 186 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Chronomancer | Arohongui's Bloodmoon | 232.466 | 5.801 | 1724 | 1216 | Permafrost Staff | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Acolyte of Chayula | Fulminating Concoction | 232.005 | 5.321 | 2112 | 186 | ninguna | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Deliberation |  |
| Gemling Legionnaire | Explosive Concoction | 226.983 | 5.803 | 2473 | 0 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Disciple of Varashta | Arohongui's Bloodmoon | 224.886 | 7.723 | 1724 | 1376 | Permafrost Staff | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Oracle | Arohongui's Bloodmoon | 224.717 | 4.686 | 1835 | 198 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Extraction, Elemental Penetration |  |
| Blood Mage | Arohongui's Bloodmoon | 223.553 | 208054 | 1987 | 1236 | Permafrost Staff | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  EHP? |
| Infiltrator | Arohongui's Bloodmoon | 222.413 | 4.390 | 1815 | 242 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Lich | Acidic Concoction | 219.137 | 5.609 | 2317 | 539 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Titan | Explosive Concoction | 219.121 | 6.071 | 2689 | 0 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Martial Artist | Arohongui's Bloodmoon | 217.186 | 4.476 | 1826 | 270 | Permafrost Staff | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |
| Pathfinder | Explosive Concoction | 215.792 | 6.061 | 2156 | 0 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |

## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)

| Ascensión | Habilidad | DPS | EHP | Soportes |  |
|---|---|---|---|---|---|
| Deadeye | Detonate Dead | 393.192 | 4.052 | Bleed III, Concentrated Area, Ferocity, Brutality II, Inexorable Critical |  |
| Acolyte of Chayula | Detonate Dead | 391.387 | 4.632 | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Poison II |  |
| Titan | Detonate Dead | 379.007 | 5.209 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Amazon | Detonate Dead | 368.484 | 4.083 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Pathfinder | Detonate Dead | 368.426 | 4.240 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Spirit Walker | Detonate Dead | 366.636 | 4.083 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Ritualist | Detonate Dead | 365.834 | 3.826 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Gemling Legionnaire | Detonate Dead | 354.318 | 4.321 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Infernalist | Detonate Dead | 342.818 | 7.203 | Ferocity, Bleed III, Concentrated Area, Brutality II, Inexorable Critical |  |
| Witchhunter | Detonate Dead | 322.159 | 4.629 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Acolyte of Chayula | Acidic Concoction | 3.850 | 760.846 | 5.060 |  |
| Deadeye | Acidic Concoction | 2.747 | 553.471 | 4.963 |  |
| Pathfinder | Acidic Concoction | 2.662 | 501.683 | 5.305 |  |
| Pathfinder | Acidic Concoction | 2.490 | 501.683 | 4.963 |  |
| Assassin | Acidic Concoction | 2.379 | 485.889 | 4.896 |  |
| Martial Artist | Acidic Concoction | 2.152 | 416.153 | 5.170 |  |
| Invoker | Acidic Concoction | 2.106 | 409.221 | 5.147 |  |
| Master at Arms | Acidic Concoction | 2.083 | 371.249 | 5.611 |  |
| Infernalist | Arohongui's Bloodmoon | 2.049 | 315.449 | 6.497 |  |
| Spirit Walker | Acidic Concoction | 2.036 | 425.181 | 4.788 |  |
| Amazon | Acidic Concoction | 2.013 | 420.428 | 4.788 |  |
| Acolyte of Chayula | Explosive Concoction | 1.997 | 369.978 | 5.397 |  |
| Disciple of Varashta | Acidic Concoction | 1.928 | 298.767 | 6.454 |  |
| Infiltrator | Acidic Concoction | 1.917 | 390.379 | 4.910 |  |
| Ritualist | Acidic Concoction | 1.823 | 406.629 | 4.483 |  |
| Knight | Acidic Concoction | 1.822 | 353.230 | 5.157 |  |
| Disciple of Varashta | Arohongui's Bloodmoon | 1.737 | 224.886 | 7.723 |  |
| Chronomancer | Acidic Concoction | 1.635 | 306.077 | 5.340 |  |
| Stormweaver | Acidic Concoction | 1.596 | 298.767 | 5.340 |  |
| Lich | Arohongui's Bloodmoon | 1.570 | 243.395 | 6.449 |  |
| Stormweaver | Arohongui's Bloodmoon | 1.472 | 253.750 | 5.801 |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 1.430 | 326.947 | 4.375 |  |
| Deadeye | Explosive Concoction | 1.398 | 245.048 | 5.707 |  |
| Chronomancer | Arohongui's Bloodmoon | 1.349 | 232.466 | 5.801 |  |
| Titan | Explosive Concoction | 1.330 | 219.121 | 6.071 |  |
| Acolyte of Chayula | Shattering Concoction | 1.327 | 249.316 | 5.321 |  |
| Gemling Legionnaire | Explosive Concoction | 1.317 | 226.983 | 5.803 |  |
| Pathfinder | Explosive Concoction | 1.308 | 215.792 | 6.061 |  |
| Pathfinder | Explosive Concoction | 1.308 | 215.792 | 6.061 |  |
| Master at Arms | Explosive Concoction | 1.297 | 206.397 | 6.282 |  |
| Invoker | Explosive Concoction | 1.281 | 237.358 | 5.397 |  |
| Assassin | Explosive Concoction | 1.272 | 235.721 | 5.397 |  |
| Invoker | Arohongui's Bloodmoon | 1.263 | 288.683 | 4.375 |  |
| Acolyte of Chayula | Fulminating Concoction | 1.235 | 232.005 | 5.321 |  |
| Lich | Acidic Concoction | 1.229 | 219.137 | 5.609 |  |
| Titan | Arohongui's Bloodmoon | 1.216 | 238.512 | 5.100 |  |
| Titan | Hammer of the Gods | 1.201 | 198.404 | 6.053 |  cond. |
| Lich | Explosive Concoction | 1.200 | 207.688 | 5.776 |  |
| Assassin | Arohongui's Bloodmoon | 1.187 | 271.392 | 4.375 |  |
| Witchhunter | Explosive Concoction | 1.172 | 211.808 | 5.535 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | 229 | 760.846 | Acidic Concoction | 760.846 | Acidic Concoction | 3.850 | Acidic Concoction |
| Deadeye | 229 | 553.471 | Acidic Concoction | 553.471 | Acidic Concoction | 2.747 | Acidic Concoction |
| Pathfinder | 234 | 501.683 | Acidic Concoction | 501.683 | Acidic Concoction | 2.662 | Acidic Concoction |
| Assassin | 229 | 485.889 | Acidic Concoction | 485.889 | Acidic Concoction | 2.379 | Acidic Concoction |
| Spirit Walker | 231 | 425.181 | Acidic Concoction | 425.181 | Acidic Concoction | 2.036 | Acidic Concoction |
| Amazon | 230 | 420.428 | Acidic Concoction | 420.428 | Acidic Concoction | 2.013 | Acidic Concoction |
| Martial Artist | 230 | 416.153 | Acidic Concoction | 416.153 | Acidic Concoction | 2.152 | Acidic Concoction |
| Invoker | 229 | 409.221 | Acidic Concoction | 409.221 | Acidic Concoction | 2.106 | Acidic Concoction |
| Ritualist | 229 | 406.629 | Acidic Concoction | 406.629 | Acidic Concoction | 1.823 | Acidic Concoction |
| Infiltrator | 231 | 390.379 | Acidic Concoction | 390.379 | Acidic Concoction | 1.917 | Acidic Concoction |
| Titan | 229 | 379.007 | Detonate Dead | 238.512 | Arohongui's Bloodmoon | 1.974 | Detonate Dead |
| Master at Arms | 166 | 371.249 | Acidic Concoction | 371.249 | Acidic Concoction | 2.083 | Acidic Concoction |
| Gemling Legionnaire | 229 | 354.318 | Detonate Dead | 226.983 | Explosive Concoction | 1.531 | Detonate Dead |
| Knight | 230 | 353.230 | Acidic Concoction | 353.230 | Acidic Concoction | 1.822 | Acidic Concoction |
| Infernalist | 230 | 342.818 | Detonate Dead | 315.449 | Arohongui's Bloodmoon | 2.469 | Detonate Dead |
| Witchhunter | 229 | 322.159 | Detonate Dead | 211.808 | Explosive Concoction | 1.491 | Detonate Dead |
| Chronomancer | 229 | 306.077 | Acidic Concoction | 306.077 | Acidic Concoction | 1.635 | Acidic Concoction |
| Tactician | 230 | 306.051 | Detonate Dead | 201.217 | Explosive Concoction | 1.279 | Detonate Dead |
| Stormweaver | 229 | 298.767 | Acidic Concoction | 298.767 | Acidic Concoction | 1.596 | Acidic Concoction |
| Disciple of Varashta | 232 | 298.767 | Acidic Concoction | 298.767 | Acidic Concoction | 1.928 | Acidic Concoction |
| Blood Mage | 230 | 297.681 | Detonate Dead | 223.553 | Arohongui's Bloodmoon | — (EHP no fiable) |  |
| Oracle | 230 | 281.790 | Detonate Dead | 224.717 | Arohongui's Bloodmoon | 1.320 | Detonate Dead |
| Shaman | 229 | 275.553 | Detonate Dead | 212.717 | Arohongui's Bloodmoon | 1.288 | Detonate Dead |
| Lich | 229 | 265.162 | Detonate Dead | 243.395 | Arohongui's Bloodmoon | 1.760 | Detonate Dead |
| Smith of Kitava | 230 | 256.701 | Detonate Dead | 160.423 | Explosive Concoction | 1.214 | Detonate Dead |
| Warbringer | 230 | 256.621 | Detonate Dead | 159.151 | Arohongui's Bloodmoon | 1.176 | Detonate Dead |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Ritualist | Explosive Grenade | 3,14 | 28.020 | 4.483 | Bleed III, Concentrated Area, Fire Attunement, Deliberation, Close Combat II |
| Ritualist | Voltaic Grenade | 3,11 | 10.453 | 4.483 | Bleed III, Concentrated Area, Deliberation, Elemental Armament II, Elemental Focus |
| Ritualist | Sulphite Grenade | 3,04 | 12.892 | 4.483 | Bleed III, Concentrated Area, Deliberation, Elemental Armament II, Elemental Focus |
| Acolyte of Chayula | Tempest Flurry | 2,83 | 35.461 | 4.504 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |
| Titan | Fury of the Mountain | 2,76 | 22.454 | 6.273 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |
| Acolyte of Chayula | Cyclone | 2,72 | 27.327 | 5.405 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Fragments Of The Past | 2,69 | 29.776 | 4.911 | Poison II, Inexorable Critical, Ferocity, Hit and Run, Deliberation |
| Acolyte of Chayula | Storm Wave | 2,64 | 47.175 | 4.175 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Acolyte of Chayula | Falling Thunder | 2,63 | 57.949 | 4.129 | Ferocity, Hit and Run, Inexorable Critical, Aftershock II, Concentrated Area |
| Acolyte of Chayula | Magnetic Salvo | 2,52 | 12.798 | 4.700 | Poison II, Ferocity, Hit and Run, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Glacial Cascade | 2,50 | 17.637 | 4.504 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Deliberation |
| Acolyte of Chayula | Acidic Concoction | 2,49 | 760.846 | 5.060 | Poison II, Ferocity, Hit and Run, Concentrated Area, Deliberation |
| Acolyte of Chayula | Armour Piercing Rounds | 2,48 | 90.089 | 5.635 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |
| Acolyte of Chayula | Ice Strike | 2,47 | 52.881 | 4.243 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Freezing Salvo | 2,41 | 27.703 | 4.700 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Haemorrhage | 2,38 | 14.908 | 5.397 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Chaos Attunement |
| Lich | Wardbound Minions | 2,37 | 13.527 | 8.304 | Elemental Penetration, Feeding Frenzy II, Concentrated Area, Deliberation, Cold Attunement |
| Acolyte of Chayula | Shattering Concoction | 2,35 | 249.316 | 5.321 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Titan | Volcanic Fissure | 2,35 | 34.759 | 5.980 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |
| Acolyte of Chayula | Cobra Lash | 2,31 | 120.661 | 4.087 | Poison II, Ferocity, Hit and Run, Inexorable Critical, Runic Infusion |
| Acolyte of Chayula | Wave of Frost | 2,27 | 27.430 | 4.504 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Escape Shot | 2,27 | 15.988 | 4.267 | Concentrated Area, Inexorable Critical, Close Combat II, Charge Inhibitor, Heavy Projectiles II |
| Acolyte of Chayula | Glacial Bolt | 2,27 | 12.369 | 5.346 | Ferocity, Hit and Run, Fresh Clip, Deliberation, Close Combat II |
| Acolyte of Chayula | Poisonburst Arrow | 2,26 | 61.059 | 4.355 | Poison II, Inexorable Critical, Ferocity, Hit and Run, Bleed II |
| Acolyte of Chayula | Voltaic Barrier | 2,24 | 11.252 | 5.421 | Ferocity, Hit and Run, Concentrated Area, Runic Infusion, Close Combat II |
| Acolyte of Chayula | Ice Shot | 2,24 | 50.256 | 4.700 | Ferocity, Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Vine Arrow | 2,21 | 45.332 | 4.309 | Poison II, Inexorable Critical, Ferocity, Hit and Run, Deliberation |
| Acolyte of Chayula | Lightning Arrow | 2,21 | 40.954 | 4.700 | Ferocity, Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Rain of Arrows | 2,21 | 116.112 | 4.198 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |
| Acolyte of Chayula | Lightning Rod | 2,17 | 21.131 | 4.700 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Lich | Wild Protector | 2,15 | 70.819 | 8.393 | Feeding Frenzy II, Bleed III, Brutality II, Heavy Swing, Heft |
| Acolyte of Chayula | Fangs of Frost | 2,13 | 31.679 | 4.769 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Elemental Armament II |
| Acolyte of Chayula | Tornado Shot | 2,13 | 35.538 | 4.309 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Deliberation |
| Acolyte of Chayula | Hailstorm Rounds | 2,12 | 15.404 | 5.397 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Gas Arrow | 2,11 | 20.866 | 4.261 | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Ferocity |
| Acolyte of Chayula | Toxic Growth | 2,11 | 13.817 | 4.261 | Poison II, Inexorable Critical, Concentrated Area, Bleed II, Ferocity |
| Acolyte of Chayula | Electrocuting Arrow | 2,08 | 48.381 | 4.700 | Ferocity, Hit and Run, Deliberation, Close Combat II, Inexorable Critical |
| Acolyte of Chayula | Fulminating Concoction | 2,06 | 232.005 | 5.321 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Deliberation |
| Acolyte of Chayula | Essence Drain | 2,05 | 22.560 | 4.918 | Ferocity, Controlled Destruction, Deliberation, Extraction, Considered Casting |
| Acolyte of Chayula | Primal Strikes | 2,05 | 28.588 | 4.603 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Inexorable Critical |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 760.846 | 2,49 | 5.060 | 3.850 | Poison II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Detonate Dead | 391.387 | 1,30 | 4.632 | 1.813 | Ferocity, Concentrated Area, Inexorable Critical, Deliberation, Poison II |  |
| Explosive Concoction | 369.978 | 1,79 | 5.397 | 1.997 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Arohongui's Bloodmoon | 326.947 | 1,52 | 4.375 | 1.430 | Ferocity, Inexorable Critical, Concentrated Area, Deliberation, Elemental Focus |  |
| Shattering Concoction | 249.316 | 2,35 | 5.321 | 1.327 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |  |
| Fulminating Concoction | 232.005 | 2,06 | 5.321 | 1.235 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 215.088 | 1,34 | 4.783 | 1.029 | Poison II, Bleed II, Concentrated Area, Deliberation, Brutality II |  cond. |
| Bleeding Concoction | 204.092 | 1,50 | 5.506 | 1.124 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Inexorable Critical |  |
| Eviscerate | 158.293 | 1,91 | 5.533 | 876 | Close Combat II, Heightened Charges, Brutality II, Runic Infusion, Heft |  cond. |
| Spiral Volley | 152.371 | 1,52 | 4.174 | 636 | Hit and Run, Heightened Charges, Bleed II, Brutality II, Inexorable Critical |  cond. |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 420.428 | 1,37 | 4.788 | 2.013 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 368.484 | 1,22 | 4.083 | 1.504 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Explosive Concoction | 211.381 | 1,02 | 5.453 | 1.153 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 189.895 | 1,18 | 4.401 | 836 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Bleeding Concoction | 160.462 | 1,18 | 4.612 | 740 | Concentrated Area, Brutality II, Heft, Ferocity, Hit and Run |  |
| Spiral Volley | 136.898 | 1,36 | 3.859 | 528 | Bleed III, Brutality II, Heightened Charges, Inexorable Critical, Hit and Run |  cond. |
| Arohongui's Bloodmoon | 136.785 | 0,64 | 3.927 | 537 | Ferocity, Extraction, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Fulminating Concoction | 120.910 | 1,07 | 5.406 | 654 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 113.272 | 1,07 | 5.426 | 615 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Eviscerate | 109.118 | 1,32 | 4.976 | 543 | Brutality II, Heavy Swing, Heft, Close Combat II, Inexorable Critical |  cond. |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 485.889 | 1,59 | 4.896 | 2.379 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 294.669 | 0,98 | 4.493 | 1.324 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 271.392 | 1,26 | 4.375 | 1.187 | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Hammer of the Gods | 246.843 | 1,54 | 4.692 | 1.158 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Explosive Concoction | 235.721 | 1,14 | 5.397 | 1.272 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Bleeding Concoction | 154.697 | 1,14 | 5.372 | 831 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Shattering Concoction | 140.861 | 1,33 | 5.321 | 750 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Cold Attunement |  |
| Fulminating Concoction | 137.498 | 1,22 | 5.321 | 732 | Ferocity, Hit and Run, Elemental Penetration, Inexorable Critical, Concentrated Area |  |
| Spiral Volley | 122.267 | 1,22 | 4.174 | 510 | Bleed II, Brutality II, Heightened Charges, Inexorable Critical, Hit and Run |  cond. |
| Eviscerate | 114.223 | 1,38 | 5.482 | 626 | Brutality II, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 297.681 | 0,99 | 208054 | 61.934 | Bleed III, Concentrated Area, Ferocity, Inexorable Critical, Brutality II |  EHP? |
| Arohongui's Bloodmoon | 223.553 | 1,04 | 208054 | 46.511 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  EHP? |
| Acidic Concoction | 189.691 | 0,62 | 208054 | 39.466 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  EHP? |
| Explosive Concoction | 169.591 | 0,82 | 208054 | 35.284 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  EHP? |
| Bleeding Concoction | 105.553 | 0,78 | 208054 | 21.961 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  EHP? |
| Hammer of the Gods | 105.552 | 0,66 | 208054 | 21.960 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Inexorable Critical |  EHP? cond. |
| Decompose | 94.580 | 1,43 | 114.644 | 10.843 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  EHP? |
| Fulminating Concoction | 89.157 | 0,79 | 208054 | 18.549 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  EHP? |
| Shattering Concoction | 88.562 | 0,84 | 208054 | 18.426 | Ferocity, Hit and Run, Inexorable Critical, Elemental Penetration, Concentrated Area |  EHP? |
| Supporting Fire | 83.088 | 1,70 | 208054 | 17.287 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 306.077 | 1,00 | 5.340 | 1.635 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Arohongui's Bloodmoon | 232.466 | 1,08 | 5.801 | 1.349 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Detonate Dead | 232.327 | 0,77 | 5.704 | 1.325 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 156.658 | 0,76 | 5.753 | 901 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 137.794 | 0,86 | 5.213 | 718 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Bleeding Concoction | 120.065 | 0,88 | 5.234 | 628 | Concentrated Area, Brutality II, Ferocity, Hit and Run, Heft |  |
| Decompose | 90.186 | 1,36 | 4.202 | 379 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Fulminating Concoction | 87.609 | 0,78 | 5.707 | 500 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Inexorable Critical |  |
| Spiral Volley | 86.693 | 0,86 | 4.492 | 389 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Shattering Concoction | 85.922 | 0,81 | 5.585 | 480 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 553.471 | 1,81 | 4.963 | 2.747 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 393.192 | 1,30 | 4.052 | 1.593 | Bleed III, Concentrated Area, Ferocity, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 245.048 | 1,19 | 5.707 | 1.398 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 191.499 | 1,19 | 4.354 | 834 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Arohongui's Bloodmoon | 188.704 | 0,88 | 3.912 | 738 | Ferocity, Inexorable Critical, Extraction, Concentrated Area, Deliberation |  |
| Spiral Volley | 160.979 | 1,60 | 4.167 | 671 | Bleed II, Brutality II, Heightened Charges, Ballistics, Close Combat II |  cond. |
| Bleeding Concoction | 156.164 | 1,15 | 5.047 | 788 | Ferocity, Concentrated Area, Hit and Run, Brutality II, Heft |  |
| Fulminating Concoction | 144.517 | 1,28 | 5.596 | 809 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 124.209 | 1,17 | 4.916 | 611 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 121.568 | 1,47 | 5.303 | 645 | Brutality II, Heavy Swing, Heft, Close Combat II, Inexorable Critical |  cond. |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 298.767 | 0,98 | 6.454 | 1.928 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 225.317 | 0,75 | 7.517 | 1.694 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 224.886 | 1,05 | 7.723 | 1.737 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Explosive Concoction | 153.397 | 0,74 | 6.398 | 981 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 135.032 | 0,84 | 6.326 | 854 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Bleeding Concoction | 117.812 | 0,87 | 6.348 | 748 | Concentrated Area, Brutality II, Ferocity, Hit and Run, Heft |  |
| Decompose | 90.186 | 1,36 | 5.045 | 455 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Fulminating Concoction | 85.589 | 0,76 | 6.355 | 544 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Inexorable Critical |  |
| Spiral Volley | 85.223 | 0,85 | 5.605 | 478 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Shattering Concoction | 83.975 | 0,79 | 6.357 | 534 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 354.318 | 1,17 | 4.321 | 1.531 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Explosive Concoction | 226.983 | 1,10 | 5.803 | 1.317 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Arohongui's Bloodmoon | 160.848 | 0,75 | 4.025 | 647 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Elemental Penetration |  |
| Bleeding Concoction | 158.212 | 1,16 | 5.144 | 814 | Brutality II, Concentrated Area, Heft, Ferocity, Hit and Run |  |
| Hammer of the Gods | 155.330 | 0,97 | 5.531 | 859 | Bleed II, Heavy Swing, Brutality II, Concentrated Area, Deliberation |  cond. |
| Acidic Concoction | 136.069 | 0,44 | 5.731 | 780 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Fulminating Concoction | 125.670 | 1,12 | 5.578 | 701 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Spiral Volley | 124.337 | 1,24 | 4.486 | 558 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Shattering Concoction | 117.190 | 1,11 | 5.443 | 638 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Eviscerate | 84.356 | 1,02 | 5.616 | 474 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 342.818 | 1,14 | 7.203 | 2.469 | Ferocity, Bleed III, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 315.449 | 1,47 | 6.497 | 2.049 | Ferocity, Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement |  |
| Acidic Concoction | 184.892 | 0,60 | 4.680 | 865 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Explosive Concoction | 177.910 | 0,86 | 5.295 | 942 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 103.672 | 0,76 | 5.159 | 535 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Hammer of the Gods | 103.414 | 0,64 | 5.055 | 523 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Inexorable Critical |  cond. |
| Decompose | 96.004 | 1,45 | 4.171 | 400 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Fulminating Concoction | 92.288 | 0,82 | 5.537 | 511 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 91.954 | 0,87 | 5.492 | 505 | Ferocity, Hit and Run, Inexorable Critical, Elemental Penetration, Concentrated Area |  |
| Supporting Fire | 81.586 | 1,67 | 9.106 | 743 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 390.379 | 1,28 | 4.910 | 1.917 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 240.831 | 0,80 | 4.508 | 1.086 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 222.413 | 1,03 | 4.390 | 976 | Ferocity, Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus |  |
| Explosive Concoction | 195.831 | 0,95 | 5.411 | 1.060 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 193.246 | 1,20 | 4.706 | 910 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Bleeding Concoction | 127.664 | 0,94 | 5.386 | 688 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Shattering Concoction | 114.949 | 1,08 | 5.336 | 613 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Cold Attunement |  |
| Fulminating Concoction | 112.643 | 1,00 | 5.336 | 601 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Inexorable Critical |  |
| Spiral Volley | 100.324 | 1,00 | 4.189 | 420 | Bleed II, Brutality II, Heightened Charges, Inexorable Critical, Hit and Run |  cond. |
| Eviscerate | 94.656 | 1,14 | 5.512 | 522 | Brutality II, Heavy Swing, Close Combat II, Heft, Runic Infusion |  cond. |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 409.221 | 1,34 | 5.147 | 2.106 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Arohongui's Bloodmoon | 288.683 | 1,34 | 4.375 | 1.263 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Deliberation |  |
| Detonate Dead | 263.458 | 0,87 | 4.713 | 1.242 | Ferocity, Inexorable Critical, Concentrated Area, Bleed III, Deliberation |  |
| Explosive Concoction | 237.358 | 1,15 | 5.397 | 1.281 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 175.599 | 1,66 | 5.321 | 934 | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 172.836 | 1,08 | 4.864 | 841 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Fulminating Concoction | 167.900 | 1,49 | 5.321 | 893 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Elemental Armament II |  |
| Bleeding Concoction | 134.838 | 0,99 | 5.598 | 755 | Concentrated Area, Ferocity, Hit and Run, Inexorable Critical, Deliberation |  |
| Spiral Volley | 108.618 | 1,08 | 4.250 | 462 | Bleed II, Heightened Charges, Hit and Run, Brutality II, Inexorable Critical |  cond. |
| Eviscerate | 92.338 | 1,11 | 5.626 | 519 | Close Combat II, Chaos Attunement, Inexorable Critical, Heightened Charges, Runic Infusion |  cond. |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 353.230 | 1,15 | 5.157 | 1.822 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 306.051 | 1,01 | 4.311 | 1.319 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Explosive Concoction | 198.467 | 0,96 | 5.826 | 1.156 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 165.444 | 1,03 | 4.921 | 814 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Deliberation |  cond. |
| Bleeding Concoction | 139.895 | 1,03 | 4.804 | 672 | Brutality II, Concentrated Area, Heft, Deliberation, Ferocity |  |
| Arohongui's Bloodmoon | 117.677 | 0,55 | 4.114 | 484 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Spiral Volley | 117.248 | 1,17 | 4.067 | 477 | Bleed II, Brutality II, Heightened Charges, Ballistics, Close Combat II |  cond. |
| Fulminating Concoction | 108.248 | 0,96 | 5.227 | 566 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Shattering Concoction | 101.914 | 0,96 | 5.050 | 515 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 81.490 | 0,98 | 5.019 | 409 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 265.162 | 0,88 | 6.638 | 1.760 | Ferocity, Concentrated Area, Bleed III, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 243.395 | 1,13 | 6.449 | 1.570 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Acidic Concoction | 219.137 | 0,72 | 5.609 | 1.229 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Explosive Concoction | 207.688 | 1,01 | 5.776 | 1.200 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Deliberation |  |
| Decompose | 126.380 | 1,91 | 4.430 | 560 | Deadly Poison II, Concentrated Area, Swift Affliction I, Controlled Destruction, Deliberation |  |
| Bleeding Concoction | 116.559 | 0,86 | 5.640 | 657 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Deliberation |  |
| Shattering Concoction | 115.968 | 1,09 | 6.059 | 703 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Hammer of the Gods | 115.712 | 0,72 | 5.530 | 640 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Heavy Swing |  cond. |
| Fulminating Concoction | 113.095 | 1,00 | 6.108 | 691 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Elemental Penetration |  |
| Supporting Fire | 80.079 | 1,64 | 8.535 | 684 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 416.153 | 1,36 | 5.170 | 2.152 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 235.781 | 0,78 | 4.737 | 1.117 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 217.186 | 1,01 | 4.476 | 972 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |
| Explosive Concoction | 200.920 | 0,97 | 5.512 | 1.108 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 170.598 | 1,06 | 4.887 | 834 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Bleeding Concoction | 129.453 | 0,95 | 5.624 | 728 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Shattering Concoction | 119.049 | 1,12 | 5.436 | 647 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Elemental Armament II |  |
| Fulminating Concoction | 118.869 | 1,06 | 5.436 | 646 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Inexorable Critical |  |
| Spiral Volley | 102.100 | 1,02 | 4.273 | 436 | Bleed II, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Eviscerate | 95.286 | 1,15 | 5.652 | 539 | Brutality II, Heavy Swing, Close Combat II, Heft, Runic Infusion |  cond. |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 371.249 | 1,21 | 5.611 | 2.083 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 306.051 | 1,01 | 4.263 | 1.305 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Explosive Concoction | 206.397 | 1,00 | 6.282 | 1.297 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 172.527 | 1,08 | 5.325 | 919 | Bleed III, Heavy Swing, Brutality II, Concentrated Area, Deliberation |  cond. |
| Spiral Volley | 121.135 | 1,21 | 4.464 | 541 | Bleed II, Brutality II, Heightened Charges, Ballistics, Close Combat II |  cond. |
| Arohongui's Bloodmoon | 117.677 | 0,55 | 4.070 | 479 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Fulminating Concoction | 112.562 | 1,00 | 5.654 | 636 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Shattering Concoction | 105.982 | 1,00 | 5.465 | 579 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Supercharged Slam | 70.655 | 1,16 | 4.905 | 347 | Bleed II, Heavy Swing, Brutality II, Concentrated Area, Heft |  |
| Decompose | 62.397 | 0,94 | 4.377 | 273 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 281.790 | 0,93 | 4.686 | 1.320 | Ferocity, Concentrated Area, Brutality II, Bleed III, Deliberation |  |
| Arohongui's Bloodmoon | 224.717 | 1,05 | 4.686 | 1.053 | Ferocity, Inexorable Critical, Concentrated Area, Extraction, Elemental Penetration |  |
| Explosive Concoction | 193.060 | 0,94 | 5.212 | 1.006 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 119.568 | 0,75 | 5.377 | 643 | Bleed III, Concentrated Area, Brutality II, Ferocity, Heavy Swing |  cond. |
| Shattering Concoction | 100.336 | 0,95 | 5.190 | 521 | Ferocity, Hit and Run, Concentrated Area, Inexorable Critical, Elemental Armament II |  |
| Fulminating Concoction | 98.956 | 0,88 | 5.256 | 520 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 81.666 | 0,99 | 5.268 | 430 | Fire Penetration II, Fire Attunement, Runic Infusion, Close Combat II, Elemental Armament II |  cond. |
| Acidic Concoction | 76.409 | 0,25 | 5.410 | 413 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 75.469 | 0,56 | 5.472 | 413 | Ferocity, Hit and Run, Concentrated Area, Brutality II, Heft |  |
| Oil Barrage | 69.936 | 0,98 | 5.176 | 362 | Ferocity, Hit and Run, Concentrated Area, Brutality II, Heft |  cond. |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 501.683 | 1,64 | 4.963 | 2.490 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Acidic Concoction | 501.683 | 1,64 | 5.305 | 2.662 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 368.426 | 1,22 | 4.240 | 1.562 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Explosive Concoction | 215.792 | 1,05 | 6.061 | 1.308 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Explosive Concoction | 215.792 | 1,05 | 6.061 | 1.308 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 198.035 | 1,23 | 4.536 | 898 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Arohongui's Bloodmoon | 165.943 | 0,77 | 4.093 | 679 | Inexorable Critical, Ferocity, Extraction, Concentrated Area, Deliberation |  |
| Bleeding Concoction | 140.451 | 1,03 | 5.364 | 753 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Bleeding Concoction | 140.451 | 1,03 | 5.364 | 753 | Concentrated Area, Ferocity, Hit and Run, Brutality II, Heft |  |
| Fulminating Concoction | 126.800 | 1,13 | 5.991 | 760 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 406.629 | 1,33 | 4.483 | 1.823 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 365.834 | 1,21 | 3.826 | 1.400 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Explosive Concoction | 195.208 | 0,95 | 5.092 | 994 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 190.642 | 1,19 | 4.126 | 787 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Bleeding Concoction | 154.648 | 1,14 | 4.327 | 669 | Concentrated Area, Brutality II, Heft, Ferocity, Hit and Run |  |
| Arohongui's Bloodmoon | 125.427 | 0,58 | 3.682 | 462 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Spiral Volley | 115.990 | 1,15 | 3.616 | 419 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Fulminating Concoction | 110.976 | 0,99 | 5.051 | 561 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Eviscerate | 104.457 | 1,26 | 4.663 | 487 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |
| Shattering Concoction | 103.262 | 0,97 | 5.068 | 523 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 275.553 | 0,91 | 4.673 | 1.288 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Arohongui's Bloodmoon | 212.717 | 0,99 | 4.673 | 994 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Explosive Concoction | 208.778 | 1,01 | 5.177 | 1.081 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 117.576 | 0,73 | 5.340 | 628 | Bleed III, Concentrated Area, Ferocity, Brutality II, Heavy Swing |  cond. |
| Fulminating Concoction | 107.871 | 0,96 | 5.221 | 563 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Shattering Concoction | 103.533 | 0,98 | 5.155 | 534 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Eviscerate | 82.862 | 1,00 | 5.233 | 434 | Runic Infusion, Close Combat II, Chaos Attunement, Heightened Charges, Elemental Penetration |  cond. |
| Bleeding Concoction | 74.888 | 0,55 | 5.445 | 408 | Ferocity, Hit and Run, Concentrated Area, Brutality II, Heft |  |
| Acidic Concoction | 72.690 | 0,24 | 5.373 | 391 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Flame Breath | 70.968 | 1,26 | 5.096 | 362 | Ferocity, Concentrated Area, Elemental Armament II, Elemental Focus, Elemental Penetration |  cond. |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 256.701 | 0,85 | 4.730 | 1.214 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 160.423 | 0,78 | 5.429 | 871 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Arohongui's Bloodmoon | 159.773 | 0,74 | 4.628 | 739 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Hammer of the Gods | 120.439 | 0,75 | 5.437 | 655 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Acidic Concoction | 114.127 | 0,37 | 5.528 | 631 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Bleeding Concoction | 110.643 | 0,81 | 5.221 | 578 | Brutality II, Concentrated Area, Heft, Deliberation, Ferocity |  |
| Eviscerate | 76.102 | 0,92 | 5.380 | 409 | Fire Penetration II, Fire Attunement, Close Combat II, Runic Infusion, Inexorable Critical |  cond. |
| Shattering Concoction | 61.501 | 0,58 | 5.406 | 332 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Inexorable Critical |  |
| Fulminating Concoction | 60.924 | 0,54 | 5.406 | 329 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Supercharged Slam | 58.974 | 0,97 | 5.376 | 317 | Bleed III, Heavy Swing, Brutality II, Concentrated Area, Heft |  |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 425.181 | 1,39 | 4.788 | 2.036 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 366.636 | 1,21 | 4.083 | 1.497 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Ferocity |  |
| Explosive Concoction | 207.330 | 1,00 | 5.453 | 1.130 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 192.049 | 1,20 | 4.401 | 845 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Bleeding Concoction | 160.773 | 1,18 | 4.612 | 741 | Concentrated Area, Brutality II, Heft, Ferocity, Hit and Run |  |
| Arohongui's Bloodmoon | 133.073 | 0,62 | 3.927 | 523 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Spiral Volley | 122.080 | 1,22 | 3.859 | 471 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Fulminating Concoction | 117.674 | 1,05 | 5.406 | 636 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 110.008 | 1,04 | 5.426 | 597 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Eviscerate | 105.415 | 1,27 | 4.976 | 525 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 298.767 | 0,98 | 5.340 | 1.596 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Arohongui's Bloodmoon | 253.750 | 1,18 | 5.801 | 1.472 | Ferocity, Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement |  |
| Detonate Dead | 249.653 | 0,83 | 5.704 | 1.424 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Explosive Concoction | 153.397 | 0,74 | 5.753 | 883 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Hammer of the Gods | 135.032 | 0,84 | 5.213 | 704 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Bleeding Concoction | 117.812 | 0,87 | 5.234 | 617 | Concentrated Area, Brutality II, Ferocity, Hit and Run, Heft |  |
| Decompose | 90.186 | 1,36 | 4.202 | 379 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Fulminating Concoction | 85.589 | 0,76 | 5.707 | 488 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Inexorable Critical |  |
| Spiral Volley | 85.223 | 0,85 | 4.492 | 383 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Shattering Concoction | 83.975 | 0,79 | 5.585 | 469 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 306.051 | 1,01 | 4.178 | 1.279 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Explosive Concoction | 201.217 | 0,97 | 5.105 | 1.027 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Bleeding Concoction | 136.898 | 1,01 | 4.654 | 637 | Brutality II, Concentrated Area, Heft, Deliberation, Ferocity |  |
| Hammer of the Gods | 136.280 | 0,85 | 4.864 | 663 | Bleed II, Heavy Swing, Brutality II, Concentrated Area, Deliberation |  cond. |
| Arohongui's Bloodmoon | 128.464 | 0,60 | 3.945 | 507 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Acidic Concoction | 117.038 | 0,38 | 5.081 | 595 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Fulminating Concoction | 110.536 | 0,98 | 5.037 | 557 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Shattering Concoction | 101.534 | 0,96 | 4.895 | 497 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Spiral Volley | 98.380 | 0,98 | 4.131 | 406 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Eviscerate | 72.529 | 0,88 | 4.911 | 356 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 379.007 | 1,26 | 5.209 | 1.974 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 238.512 | 1,11 | 5.100 | 1.216 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Elemental Penetration |  |
| Explosive Concoction | 219.121 | 1,06 | 6.071 | 1.330 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 198.404 | 1,24 | 6.053 | 1.201 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Bleeding Concoction | 176.419 | 1,30 | 5.806 | 1.024 | Brutality II, Concentrated Area, Heft, Deep Cuts II, Swift Affliction II |  |
| Acidic Concoction | 169.580 | 0,55 | 6.186 | 1.049 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Eviscerate | 103.284 | 1,25 | 6.018 | 622 | Fire Penetration II, Fire Attunement, Close Combat II, Runic Infusion, Inexorable Critical |  cond. |
| Oil Barrage | 99.736 | 1,40 | 5.755 | 574 | Bleed III, Brutality II, Concentrated Area, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 99.005 | 1,62 | 5.953 | 589 | Bleed III, Heavy Swing, Brutality II, Concentrated Area, Heft |  |
| Spiral Volley | 93.345 | 0,93 | 5.257 | 491 | Bleed III, Brutality II, Heightened Charges, Inexorable Critical, Poison II |  cond. |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 256.621 | 0,85 | 4.584 | 1.176 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Arohongui's Bloodmoon | 159.151 | 0,74 | 4.489 | 714 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Focus |  |
| Explosive Concoction | 155.929 | 0,76 | 5.251 | 819 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 117.236 | 0,73 | 5.261 | 617 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Acidic Concoction | 114.127 | 0,37 | 5.342 | 610 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Bleeding Concoction | 110.643 | 0,81 | 5.058 | 560 | Brutality II, Concentrated Area, Heft, Deliberation, Ferocity |  |
| Eviscerate | 72.590 | 0,88 | 5.204 | 378 | Fire Penetration II, Fire Attunement, Close Combat II, Runic Infusion, Inexorable Critical |  cond. |
| Shattering Concoction | 61.210 | 0,58 | 5.229 | 320 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Inexorable Critical |  |
| Fulminating Concoction | 60.627 | 0,54 | 5.229 | 317 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Spiral Volley | 58.950 | 0,59 | 4.597 | 271 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 322.159 | 1,07 | 4.629 | 1.491 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Explosive Concoction | 211.808 | 1,03 | 5.535 | 1.172 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Fire Attunement |  |
| Bleeding Concoction | 144.103 | 1,06 | 5.077 | 732 | Brutality II, Concentrated Area, Heft, Deliberation, Ferocity |  |
| Hammer of the Gods | 143.453 | 0,89 | 5.294 | 759 | Bleed II, Heavy Swing, Brutality II, Concentrated Area, Deliberation |  cond. |
| Arohongui's Bloodmoon | 135.225 | 0,63 | 4.248 | 575 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Acidic Concoction | 123.198 | 0,40 | 5.573 | 687 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Fulminating Concoction | 116.353 | 1,03 | 5.520 | 642 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Shattering Concoction | 106.878 | 1,01 | 5.319 | 569 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Spiral Volley | 103.557 | 1,03 | 4.577 | 474 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Eviscerate | 76.346 | 0,92 | 5.334 | 407 | Brutality II, Heavy Swing, Heft, Close Combat II, Heightened Charges |  cond. |

