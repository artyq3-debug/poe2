# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **2450 de 4931** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 3149. Habilidades sin daño propio (auras, buffs, etc.): 229.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Deadeye | Acidic Concoction | 464.669 | 4.787 | 2048 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Pathfinder | Acidic Concoction | 421.186 | 5.118 | 2048 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Assassin | Acidic Concoction | 384.306 | 4.783 | 2090 | 186 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Spirit Walker | Acidic Concoction | 356.975 | 4.624 | 2016 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Amazon | Acidic Concoction | 352.974 | 4.624 | 2016 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Ritualist | Acidic Concoction | 341.378 | 4.748 | 2072 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Acolyte of Chayula | Explosive Concoction | 313.326 | 5.223 | 2069 | 186 | ninguna | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Infiltrator | Acidic Concoction | 308.746 | 4.797 | 2090 | 186 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Gemling Legionnaire | Acidic Concoction | 275.737 | 5.032 | 2276 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Master at Arms | Anchor Drop | 275.384 | 4.918 | 2188 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Knight | Anchor Drop | 269.926 | 4.865 | 2129 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Spirit Walker | Bleeding Concoction | 267.705 | 4.358 | 2058 | 0 | ninguna | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Amazon | Bleeding Concoction | 262.933 | 4.358 | 2058 | 0 | ninguna | Concentrated Area, Pure Brutality, Deep Cuts II, Heft, Inexorable Critical |  |
| Gemling Legionnaire | Anchor Drop | 257.367 | 5.185 | 2314 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Cooldown Recovery II, Concentrated Area |  |
| Ritualist | Bleeding Concoction | 256.650 | 4.477 | 2116 | 0 | ninguna | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Assassin | Bleeding Concoction | 256.207 | 4.644 | 1974 | 186 | ninguna | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Witchhunter | Anchor Drop | 255.116 | 4.604 | 2077 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Assassin | Hammer of the Gods | 250.892 | 4.544 | 1974 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Deadeye | Anchor Drop | 248.311 | 4.354 | 2090 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Pathfinder | Anchor Drop | 248.311 | 4.536 | 2090 | 0 | Pointed Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Witchhunter | Acidic Concoction | 246.011 | 4.992 | 2056 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Acolyte of Chayula | Bleeding Concoction | 237.629 | 4.732 | 2016 | 186 | ninguna | Concentrated Area, Brutality II, Heft, Deliberation, Deep Cuts II |  |
| Master at Arms | Acidic Concoction | 236.943 | 5.135 | 2287 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Invoker | Bleeding Concoction | 236.232 | 4.815 | 2016 | 214 | ninguna | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Tactician | Acidic Concoction | 233.711 | 4.559 | 2056 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Tactician | Anchor Drop | 233.563 | 4.604 | 2077 | 0 | Pointed Maul | Bleed II, Heavy Swing, Cooldown Recovery II, Pure Brutality, Concentrated Area |  |
| Acolyte of Chayula | Hammer of the Gods | 231.900 | 4.587 | 1995 | 186 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Titan | Molten Crash | 231.163 | 6.462 | 2633 | 0 | Ashbark Talisman | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Martial Artist | Bleeding Concoction | 226.402 | 4.838 | 2027 | 214 | ninguna | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Knight | Acidic Concoction | 224.741 | 4.750 | 2077 | 0 | ninguna | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Infiltrator | Bleeding Concoction | 208.576 | 4.659 | 1974 | 186 | ninguna | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Acolyte of Chayula | Shattering Concoction | 208.360 | 5.230 | 2037 | 208 | ninguna | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |  |
| Deadeye | Explosive Concoction | 207.763 | 5.503 | 2079 | 0 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Invoker | Explosive Concoction | 201.724 | 5.223 | 2069 | 186 | ninguna | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Titan | Hammer of the Gods | 198.404 | 5.859 | 2613 | 0 | Ruination Maul | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Infiltrator | Hammer of the Gods | 197.277 | 4.558 | 1974 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Spirit Walker | Hammer of the Gods | 194.564 | 4.382 | 1974 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Ritualist | Hammer of the Gods | 193.181 | 4.498 | 2028 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Amazon | Hammer of the Gods | 191.858 | 4.382 | 1974 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Martial Artist | Hammer of the Gods | 189.904 | 4.689 | 2006 | 214 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |

## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)

| Ascensión | Habilidad | DPS | EHP | Soportes |  |
|---|---|---|---|---|---|
| Deadeye | Detonate Dead | 394.978 | 3.869 | Bleed III, Concentrated Area, Ferocity, Pure Brutality, Inexorable Critical |  |
| Titan | Detonate Dead | 381.161 | 4.997 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Pathfinder | Detonate Dead | 370.147 | 4.048 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Master at Arms | Detonate Dead | 306.051 | 4.075 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Knight | Detonate Dead | 306.051 | 4.120 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Oracle | Detonate Dead | 287.726 | 4.509 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Assassin | Detonate Dead | 286.143 | 4.344 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Shaman | Detonate Dead | 281.962 | 4.497 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Warbringer | Detonate Dead | 258.052 | 4.400 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Smith of Kitava | Detonate Dead | 258.052 | 4.542 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Deadeye | Acidic Concoction | 2.224 | 464.669 | 4.787 |  |
| Pathfinder | Acidic Concoction | 2.156 | 421.186 | 5.118 |  |
| Assassin | Acidic Concoction | 1.838 | 384.306 | 4.783 |  |
| Spirit Walker | Acidic Concoction | 1.651 | 356.975 | 4.624 |  |
| Acolyte of Chayula | Explosive Concoction | 1.636 | 313.326 | 5.223 |  |
| Amazon | Acidic Concoction | 1.632 | 352.974 | 4.624 |  |
| Ritualist | Acidic Concoction | 1.621 | 341.378 | 4.748 |  |
| Titan | Molten Crash | 1.494 | 231.163 | 6.462 |  |
| Infiltrator | Acidic Concoction | 1.481 | 308.746 | 4.797 |  |
| Gemling Legionnaire | Acidic Concoction | 1.387 | 275.737 | 5.032 |  |
| Master at Arms | Anchor Drop | 1.354 | 275.384 | 4.918 |  |
| Gemling Legionnaire | Anchor Drop | 1.334 | 257.367 | 5.185 |  |
| Knight | Anchor Drop | 1.313 | 269.926 | 4.865 |  |
| Witchhunter | Acidic Concoction | 1.228 | 246.011 | 4.992 |  |
| Master at Arms | Acidic Concoction | 1.217 | 236.943 | 5.135 |  |
| Assassin | Bleeding Concoction | 1.190 | 256.207 | 4.644 |  |
| Witchhunter | Anchor Drop | 1.174 | 255.116 | 4.604 |  |
| Spirit Walker | Bleeding Concoction | 1.167 | 267.705 | 4.358 |  |
| Titan | Hammer of the Gods | 1.163 | 198.404 | 5.859 |  cond. |
| Ritualist | Bleeding Concoction | 1.149 | 256.650 | 4.477 |  |
| Amazon | Bleeding Concoction | 1.146 | 262.933 | 4.358 |  |
| Deadeye | Explosive Concoction | 1.143 | 207.763 | 5.503 |  |
| Assassin | Hammer of the Gods | 1.140 | 250.892 | 4.544 |  cond. |
| Invoker | Bleeding Concoction | 1.137 | 236.232 | 4.815 |  |
| Pathfinder | Anchor Drop | 1.126 | 248.311 | 4.536 |  |
| Acolyte of Chayula | Bleeding Concoction | 1.125 | 237.629 | 4.732 |  |
| Martial Artist | Bleeding Concoction | 1.095 | 226.402 | 4.838 |  |
| Acolyte of Chayula | Shattering Concoction | 1.090 | 208.360 | 5.230 |  |
| Deadeye | Anchor Drop | 1.081 | 248.311 | 4.354 |  |
| Tactician | Anchor Drop | 1.075 | 233.563 | 4.604 |  |
| Pathfinder | Explosive Concoction | 1.070 | 183.015 | 5.844 |  |
| Knight | Acidic Concoction | 1.068 | 224.741 | 4.750 |  |
| Tactician | Acidic Concoction | 1.065 | 233.711 | 4.559 |  |
| Acolyte of Chayula | Hammer of the Gods | 1.064 | 231.900 | 4.587 |  cond. |
| Invoker | Explosive Concoction | 1.054 | 201.724 | 5.223 |  |
| Disciple of Varashta | Bleeding Concoction | 1.047 | 169.328 | 6.181 |  |
| Lich | Acidic Concoction | 1.007 | 183.980 | 5.472 |  |
| Infiltrator | Bleeding Concoction | 972 | 208.576 | 4.659 |  |
| Martial Artist | Explosive Concoction | 912 | 170.891 | 5.334 |  |
| Infiltrator | Hammer of the Gods | 899 | 197.277 | 4.558 |  cond. |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Deadeye | 141 | 464.669 | Acidic Concoction | 464.669 | Acidic Concoction | 2.224 | Acidic Concoction |
| Pathfinder | 141 | 421.186 | Acidic Concoction | 421.186 | Acidic Concoction | 2.156 | Acidic Concoction |
| Assassin | 121 | 384.306 | Acidic Concoction | 384.306 | Acidic Concoction | 1.838 | Acidic Concoction |
| Titan | 99 | 381.161 | Detonate Dead | 231.163 | Molten Crash | 1.905 | Detonate Dead |
| Spirit Walker | 120 | 356.975 | Acidic Concoction | 356.975 | Acidic Concoction | 1.651 | Acidic Concoction |
| Amazon | 120 | 352.974 | Acidic Concoction | 352.974 | Acidic Concoction | 1.632 | Acidic Concoction |
| Ritualist | 120 | 341.378 | Acidic Concoction | 341.378 | Acidic Concoction | 1.621 | Acidic Concoction |
| Acolyte of Chayula | 133 | 313.326 | Explosive Concoction | 313.326 | Explosive Concoction | 1.636 | Explosive Concoction |
| Infiltrator | 121 | 308.746 | Acidic Concoction | 308.746 | Acidic Concoction | 1.481 | Acidic Concoction |
| Master at Arms | 83 | 306.051 | Detonate Dead | 275.384 | Anchor Drop | 1.354 | Anchor Drop |
| Knight | 117 | 306.051 | Detonate Dead | 269.926 | Anchor Drop | 1.313 | Anchor Drop |
| Oracle | 120 | 287.726 | Detonate Dead | 157.398 | Explosive Concoction | 1.297 | Detonate Dead |
| Shaman | 120 | 281.962 | Detonate Dead | 174.344 | Explosive Concoction | 1.268 | Detonate Dead |
| Gemling Legionnaire | 129 | 275.737 | Acidic Concoction | 275.737 | Acidic Concoction | 1.387 | Acidic Concoction |
| Warbringer | 99 | 258.052 | Detonate Dead | 119.335 | Molten Crash | 1.135 | Detonate Dead |
| Smith of Kitava | 99 | 258.052 | Detonate Dead | 125.226 | Molten Crash | 1.172 | Detonate Dead |
| Witchhunter | 129 | 255.116 | Anchor Drop | 255.116 | Anchor Drop | 1.228 | Acidic Concoction |
| Invoker | 133 | 236.232 | Bleeding Concoction | 236.232 | Bleeding Concoction | 1.137 | Bleeding Concoction |
| Tactician | 129 | 233.711 | Acidic Concoction | 233.711 | Acidic Concoction | 1.075 | Anchor Drop |
| Martial Artist | 134 | 226.402 | Bleeding Concoction | 226.402 | Bleeding Concoction | 1.095 | Bleeding Concoction |
| Lich | 118 | 183.980 | Acidic Concoction | 183.980 | Acidic Concoction | 1.007 | Acidic Concoction |
| Chronomancer | 129 | 171.593 | Bleeding Concoction | 171.593 | Bleeding Concoction | 870 | Bleeding Concoction |
| Stormweaver | 129 | 169.328 | Bleeding Concoction | 169.328 | Bleeding Concoction | 858 | Bleeding Concoction |
| Disciple of Varashta | 128 | 169.328 | Bleeding Concoction | 169.328 | Bleeding Concoction | 1.047 | Bleeding Concoction |
| Blood Mage | 118 | 159.253 | Acidic Concoction | 159.253 | Acidic Concoction | — (EHP no fiable) |  |
| Infernalist | 119 | 155.230 | Acidic Concoction | 155.230 | Acidic Concoction | 729 | Supporting Fire |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Acolyte of Chayula | Lightning Arrow | 3,70 | 42.437 | 4.555 | Ferocity, Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II |
| Ritualist | Voltaic Grenade | 2,93 | 10.378 | 4.759 | Bleed III, Concentrated Area, Deliberation, Elemental Armament II, Elemental Focus |
| Titan | Fury of the Mountain | 2,63 | 20.591 | 6.253 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |
| Acolyte of Chayula | Armour Piercing Rounds | 2,52 | 89.148 | 5.450 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |
| Assassin | Blades of the Blackguard | 2,49 | 14.001 | 4.544 | Poison II, Bleed II, Brutality II, Concentrated Area, Close Combat II |
| Acolyte of Chayula | Shred | 2,40 | 24.604 | 4.356 | Bleed III, Inexorable Critical, Ferocity, Hit and Run, Brutality II |
| Acolyte of Chayula | Tempest Flurry | 2,37 | 35.461 | 4.365 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |
| Titan | Molten Crash | 2,36 | 231.163 | 6.462 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |
| Assassin | Cull The Weak | 2,35 | 37.015 | 4.134 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |
| Ritualist | Righteous Descent | 2,30 | 31.584 | 4.563 | Bleed III, Concentrated Area, Inexorable Critical, Aftershock II, Lightning Attunement |
| Titan | Volcanic Fissure | 2,27 | 34.759 | 5.791 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |
| Stormweaver | Rhoa Mount | 2,26 | 11.942 | 7.460 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |
| Chronomancer | Rhoa Mount | 2,26 | 11.942 | 7.460 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |
| Disciple of Varashta | Rhoa Mount | 2,26 | 11.942 | 8.658 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |
| Acolyte of Chayula | Haemorrhage | 2,25 | 14.083 | 5.223 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Inexorable Critical |
| Acolyte of Chayula | Ice Shot | 2,23 | 50.256 | 4.555 | Ferocity, Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II |
| Amazon | Siege of Sands | 2,22 | 22.107 | 4.361 | Bleed II, Heavy Swing, Pure Brutality, Inexorable Critical, Heft |
| Acolyte of Chayula | Tasalio's Charge | 2,19 | 62.745 | 4.930 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II |
| Acolyte of Chayula | Glacial Bolt | 2,13 | 12.369 | 5.175 | Ferocity, Hit and Run, Fresh Clip, Deliberation, Close Combat II |
| Acolyte of Chayula | Galvanic Rounds | 2,13 | 84.011 | 5.466 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |
| Acolyte of Chayula | Storm Wave | 2,13 | 47.175 | 4.047 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Amazon | Blades of the Blackguard | 2,10 | 11.846 | 4.229 | Poison II, Bleed II, Brutality II, Concentrated Area, Close Combat II |
| Spirit Walker | Blades of the Blackguard | 2,06 | 11.608 | 4.229 | Poison II, Bleed II, Brutality II, Concentrated Area, Close Combat II |
| Acolyte of Chayula | Comet | 2,06 | 46.154 | 4.276 | Ferocity, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |
| Acolyte of Chayula | Hailstorm Rounds | 2,05 | 15.404 | 5.223 | Ferocity, Hit and Run, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Blood Hunt | 2,05 | 27.773 | 4.090 | Poison II, Concentrated Area, Ferocity, Hit and Run, Close Combat II |
| Ritualist | Blades of the Blackguard | 2,03 | 11.450 | 4.344 | Poison II, Bleed II, Brutality II, Concentrated Area, Close Combat II |
| Invoker | Lightning Arrow | 2,03 | 23.278 | 4.635 | Ferocity, Hit and Run, Deliberation, Close Combat II, Chaos Attunement |
| Acolyte of Chayula | Rain of Arrows | 2,00 | 116.556 | 4.073 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |
| Acolyte of Chayula | Shattering Concoction | 1,98 | 208.360 | 5.230 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |
| Titan | Supercharged Slam | 1,97 | 124.070 | 5.540 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |
| Acolyte of Chayula | Tear Through Reality | 1,96 | 118.971 | 4.597 | Poison II, Inexorable Critical, Concentrated Area, Cooldown Recovery II, Overextend |
| Acolyte of Chayula | Shockchain Arrow | 1,96 | 25.116 | 4.555 | Ferocity, Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Fragments Of The Past | 1,96 | 29.678 | 4.755 | Poison II, Inexorable Critical, Ferocity, Hit and Run, Deliberation |
| Acolyte of Chayula | Hexblast | 1,95 | 42.612 | 4.751 | Ferocity, Concentrated Area, Deliberation, Controlled Destruction, Extraction |
| Acolyte of Chayula | Ice Shards | 1,93 | 24.485 | 5.281 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |
| Acolyte of Chayula | Shattering Spite | 1,93 | 71.229 | 5.271 | Ferocity, Hit and Run, Concentrated Area, Close Combat II, Elemental Penetration |
| Lich | Decompose | 1,92 | 125.539 | 4.833 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |
| Infiltrator | Blades of the Blackguard | 1,90 | 10.722 | 4.558 | Bleed II, Poison II, Brutality II, Concentrated Area, Close Combat II |
| Gemling Legionnaire | Siege Cascade | 1,90 | 14.615 | 4.994 | Bleed II, Poison II, Concentrated Area, Brutality II, Heft |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Explosive Concoction | 313.326 | 1,82 | 5.223 | 1.636 | Ferocity, Hit and Run, Fire Penetration II, Concentrated Area, Deliberation |  |
| Bleeding Concoction | 237.629 | 1,09 | 4.732 | 1.125 | Concentrated Area, Brutality II, Heft, Deliberation, Deep Cuts II |  |
| Hammer of the Gods | 231.900 | 1,26 | 4.587 | 1.064 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Shattering Concoction | 208.360 | 1,98 | 5.230 | 1.090 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Deliberation |  |
| Spiral Volley | 152.371 | 1,52 | 4.047 | 617 | Hit and Run, Heightened Charges, Bleed II, Brutality II, Inexorable Critical |  cond. |
| Rapid Shot | 126.242 | 1,82 | 5.304 | 670 | Fresh Clip, Ferocity, Hit and Run, Deliberation, Close Combat II |  |
| Decompose | 119.224 | 1,82 | 4.736 | 565 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Tear Through Reality | 118.971 | 1,96 | 4.597 | 547 | Poison II, Inexorable Critical, Concentrated Area, Cooldown Recovery II, Overextend |  |
| Rain of Arrows | 116.556 | 2,00 | 4.073 | 475 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |  cond. |
| Flame Breath | 97.871 | 1,71 | 5.223 | 511 | Ferocity, Fire Penetration II, Concentrated Area, Deliberation, Close Combat II |  cond. |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 352.974 | 1,28 | 4.624 | 1.632 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 262.933 | 1,21 | 4.358 | 1.146 | Concentrated Area, Pure Brutality, Deep Cuts II, Heft, Inexorable Critical |  |
| Hammer of the Gods | 191.858 | 1,05 | 4.382 | 841 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Eviscerate | 150.203 | 1,25 | 4.364 | 655 | Pure Brutality, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |
| Arohongui's Bloodmoon | 136.785 | 1,01 | 3.797 | 519 | Ferocity, Extraction, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Fulminating Concoction | 102.518 | 1,08 | 5.220 | 535 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Oil Barrage | 90.345 | 1,02 | 4.456 | 403 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rapid Shot | 76.788 | 1,11 | 4.632 | 356 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Infernal Step | 75.007 | 1,12 | 4.364 | 327 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Rain of Arrows | 68.275 | 1,17 | 3.931 | 268 | Concentrated Area, Hourglass, Inexorable Critical, Brutality II, Deliberation |  cond. |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 384.306 | 1,39 | 4.783 | 1.838 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 286.143 | 0,99 | 4.344 | 1.243 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Bleeding Concoction | 256.207 | 1,18 | 4.644 | 1.190 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 250.892 | 1,37 | 4.544 | 1.140 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Spiral Volley | 122.267 | 1,22 | 4.047 | 495 | Bleed II, Brutality II, Heightened Charges, Inexorable Critical, Hit and Run |  cond. |
| Shattering Concoction | 118.502 | 1,13 | 5.150 | 610 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Cold Attunement |  |
| Molten Crash | 97.849 | 1,00 | 5.307 | 519 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Tear Through Reality | 82.711 | 1,36 | 4.555 | 377 | Poison II, Inexorable Critical, Concentrated Area, Scouring Flame, Overextend |  |
| Rapid Shot | 76.945 | 1,11 | 5.304 | 408 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Bursting Fen Toad | 75.180 | 1,53 | 4.500 | 338 | Concentrated Area, Brutality II, Heft, Deadly Poison II, Swift Affliction II |  |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 159.253 | 0,58 | 208054 | 33.133 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  EHP? |
| Bleeding Concoction | 144.078 | 0,66 | 208054 | 29.976 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  EHP? |
| Hammer of the Gods | 106.815 | 0,58 | 208054 | 22.223 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  EHP? cond. |
| Decompose | 93.948 | 1,43 | 114.647 | 10.771 | Deadly Poison II, Concentrated Area, Swift Affliction I, Controlled Destruction, Deliberation |  EHP? |
| Supporting Fire | 83.088 | 1,70 | 208054 | 17.287 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  EHP? |
| Molten Crash | 67.605 | 0,69 | 208054 | 14.065 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  EHP? |
| Eviscerate | 63.277 | 0,53 | 208054 | 13.165 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  EHP? cond. |
| Supercharged Slam | 59.859 | 0,95 | 208054 | 12.454 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  EHP? |
| Spiral Volley | 55.650 | 0,55 | 208054 | 11.578 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Poison II |  EHP? cond. |
| Fangs of Agnar | 41.477 | 0,80 | 208054 | 8.629 | Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Armament II, Elemental Focus |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 171.593 | 0,79 | 5.067 | 870 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Explosive Concoction | 131.576 | 0,76 | 5.675 | 747 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 122.466 | 1,02 | 5.298 | 649 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Supporting Fire | 71.757 | 1,47 | 8.441 | 606 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Oil Barrage | 68.253 | 0,77 | 5.170 | 353 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  cond. |
| Wild Protector | 53.873 | 1,20 | 8.188 | 441 | Feeding Frenzy II, Bleed III, Brutality II, Heavy Swing, Heft |  |
| Rapid Shot | 50.137 | 0,72 | 5.572 | 279 | Fresh Clip, Ferocity, Hit and Run, Fire Attunement, Elemental Penetration |  |
| Ember Fusillade | 44.186 | 1,31 | 5.978 | 264 | Ferocity, Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation |  |
| Boneshatter | 38.959 | 0,83 | 5.027 | 196 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Kelari's Malediction | 36.015 | 1,04 | 7.952 | 286 | Bleed III, Concentrated Area, Brutality II, Heft, Hulking Minions |  |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 464.669 | 1,69 | 4.787 | 2.224 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 394.978 | 1,37 | 3.869 | 1.528 | Bleed III, Concentrated Area, Ferocity, Pure Brutality, Inexorable Critical |  |
| Anchor Drop | 248.311 | 0,97 | 4.354 | 1.081 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Explosive Concoction | 207.763 | 1,20 | 5.503 | 1.143 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Arohongui's Bloodmoon | 188.704 | 1,39 | 3.780 | 713 | Ferocity, Inexorable Critical, Extraction, Concentrated Area, Deliberation |  |
| Hammer of the Gods | 174.927 | 0,95 | 4.395 | 769 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Eviscerate | 163.616 | 1,37 | 4.432 | 725 | Pure Brutality, Heavy Swing, Close Combat II, Heft, Inexorable Critical |  cond. |
| Spiral Volley | 160.979 | 1,60 | 4.025 | 648 | Bleed II, Brutality II, Heightened Charges, Ballistics, Close Combat II |  cond. |
| Fulminating Concoction | 122.470 | 1,29 | 5.397 | 661 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Shattering Concoction | 105.240 | 1,00 | 4.742 | 499 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 169.328 | 0,78 | 6.181 | 1.047 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Explosive Concoction | 128.703 | 0,75 | 6.326 | 814 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 119.819 | 1,00 | 6.514 | 781 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Supporting Fire | 71.757 | 1,47 | 9.512 | 683 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Oil Barrage | 68.749 | 0,78 | 6.284 | 432 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Hit and Run |  cond. |
| Wild Protector | 53.873 | 1,20 | 9.355 | 504 | Feeding Frenzy II, Bleed III, Brutality II, Heavy Swing, Heft |  |
| Rapid Shot | 48.443 | 0,70 | 6.305 | 305 | Fresh Clip, Ferocity, Hit and Run, Fire Attunement, Elemental Penetration |  |
| Ember Fusillade | 42.878 | 1,27 | 7.771 | 333 | Ferocity, Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation |  |
| Boneshatter | 38.149 | 0,81 | 6.141 | 234 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Kelari's Malediction | 36.015 | 1,04 | 9.161 | 330 | Bleed III, Concentrated Area, Brutality II, Heft, Hulking Minions |  |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 275.737 | 1,00 | 5.032 | 1.387 | Poison II, Ferocity, Hit and Run, Brutality II, Concentrated Area |  |
| Anchor Drop | 257.367 | 1,01 | 5.185 | 1.334 | Bleed II, Heavy Swing, Pure Brutality, Cooldown Recovery II, Concentrated Area |  |
| Arohongui's Bloodmoon | 160.848 | 1,18 | 3.892 | 626 | Extraction, Ferocity, Concentrated Area, Inexorable Critical, Elemental Penetration |  |
| Spiral Volley | 110.611 | 1,10 | 4.075 | 451 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Fulminating Concoction | 106.492 | 1,12 | 5.380 | 573 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Molten Crash | 79.829 | 0,82 | 6.263 | 500 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Rain of Arrows | 69.749 | 1,20 | 4.406 | 307 | Concentrated Area, Hourglass, Fire Attunement, Deliberation, Close Combat II |  cond. |
| Rapid Shot | 65.889 | 0,95 | 5.724 | 377 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Elemental Armament II |  |
| Decompose | 65.538 | 1,00 | 5.331 | 349 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Flame Breath | 65.431 | 1,14 | 5.245 | 343 | Elemental Penetration, Ferocity, Concentrated Area, Elemental Focus, Elemental Armament II |  cond. |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 155.230 | 0,56 | 4.580 | 711 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 140.702 | 0,65 | 5.010 | 705 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 104.362 | 0,57 | 4.968 | 518 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Decompose | 95.372 | 1,46 | 4.599 | 439 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Supporting Fire | 81.586 | 1,67 | 8.935 | 729 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Molten Crash | 70.833 | 0,72 | 5.738 | 406 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Eviscerate | 61.689 | 0,51 | 5.397 | 333 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Supercharged Slam | 58.442 | 0,93 | 5.069 | 296 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Spiral Volley | 54.706 | 0,54 | 4.050 | 222 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Poison II |  cond. |
| Ember Fusillade | 50.066 | 1,49 | 6.905 | 346 | Ferocity, Elemental Focus, Controlled Destruction, Deliberation, Fire Attunement |  |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 308.746 | 1,12 | 4.797 | 1.481 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 233.276 | 0,81 | 4.359 | 1.017 | Bleed III, Ferocity, Concentrated Area, Brutality II, Inexorable Critical |  |
| Bleeding Concoction | 208.576 | 0,96 | 4.659 | 972 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 197.277 | 1,08 | 4.558 | 899 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Spiral Volley | 100.324 | 1,00 | 4.062 | 408 | Bleed II, Brutality II, Heightened Charges, Inexorable Critical, Hit and Run |  cond. |
| Shattering Concoction | 96.721 | 0,92 | 5.164 | 499 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Cold Attunement |  |
| Molten Crash | 81.067 | 0,83 | 5.322 | 431 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Tear Through Reality | 74.739 | 1,23 | 4.569 | 341 | Inexorable Critical, Poison II, Concentrated Area, Scouring Flame, Overextend |  |
| Rapid Shot | 63.191 | 0,91 | 5.319 | 336 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Supercharged Slam | 55.243 | 0,88 | 4.462 | 246 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 236.232 | 1,09 | 4.815 | 1.137 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Explosive Concoction | 201.724 | 1,17 | 5.223 | 1.054 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 188.179 | 1,03 | 4.666 | 878 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Shattering Concoction | 148.285 | 1,41 | 5.230 | 776 | Inexorable Critical, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Spiral Volley | 108.618 | 1,08 | 4.122 | 448 | Bleed II, Heightened Charges, Hit and Run, Brutality II, Inexorable Critical |  cond. |
| Rain of Arrows | 75.238 | 1,29 | 4.146 | 312 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |  cond. |
| Tear Through Reality | 73.308 | 1,21 | 4.675 | 343 | Poison II, Inexorable Critical, Concentrated Area, Cooldown Recovery II, Overextend |  |
| Rapid Shot | 72.982 | 1,05 | 5.304 | 387 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Deliberation |  |
| Flame Breath | 67.941 | 1,19 | 5.223 | 355 | Fire Penetration II, Ferocity, Concentrated Area, Elemental Armament II, Elemental Focus |  cond. |
| Decompose | 67.199 | 1,03 | 4.866 | 327 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 306.051 | 1,06 | 4.120 | 1.261 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 269.926 | 1,06 | 4.865 | 1.313 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Acidic Concoction | 224.741 | 0,82 | 4.750 | 1.068 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Hammer of the Gods | 157.323 | 0,86 | 4.703 | 740 | Bleed II, Brutality II, Concentrated Area, Heavy Swing, Deliberation |  cond. |
| Eviscerate | 109.209 | 0,91 | 4.819 | 526 | Brutality II, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |
| Molten Crash | 106.307 | 1,09 | 5.531 | 588 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Aftershock II |  |
| Decompose | 62.397 | 0,95 | 4.616 | 288 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Flame Breath | 53.294 | 0,93 | 5.059 | 270 | Fire Penetration II, Ferocity, Concentrated Area, Elemental Armament II, Fire Attunement |  cond. |
| Shield Wall | 51.958 | 1,05 | 6.627 | 344 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Fangs of Agnar | 48.984 | 0,95 | 4.949 | 242 | Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Armament II, Elemental Focus |  |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 183.980 | 0,67 | 5.472 | 1.007 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 140.702 | 0,65 | 5.654 | 795 | Concentrated Area, Pure Brutality, Heft, Inexorable Critical, Deliberation |  |
| Decompose | 125.539 | 1,92 | 4.833 | 607 | Deadly Poison II, Swift Affliction I, Concentrated Area, Controlled Destruction, Deliberation |  |
| Hammer of the Gods | 115.557 | 0,63 | 5.429 | 627 | Poison II, Concentrated Area, Bleed II, Heavy Swing, Brutality II |  cond. |
| Molten Crash | 84.324 | 0,86 | 6.313 | 532 | Ferocity, Hit and Run, Aftershock II, Fire Penetration II, Concentrated Area |  |
| Supporting Fire | 80.079 | 1,64 | 8.404 | 673 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Spiral Volley | 63.030 | 0,63 | 4.761 | 300 | Bleed III, Poison II, Heightened Charges, Brutality II, Inexorable Critical |  cond. |
| Eviscerate | 61.689 | 0,51 | 5.843 | 360 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Supercharged Slam | 58.442 | 0,93 | 5.718 | 334 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Fangs of Agnar | 47.924 | 0,93 | 6.081 | 291 | Inexorable Critical, Concentrated Area, Elemental Penetration, Elemental Armament II, Elemental Focus |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 226.402 | 1,04 | 4.838 | 1.095 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Hammer of the Gods | 189.904 | 1,04 | 4.689 | 890 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Explosive Concoction | 170.891 | 0,99 | 5.334 | 912 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Spiral Volley | 102.100 | 1,02 | 4.143 | 423 | Bleed II, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Shattering Concoction | 99.379 | 0,94 | 5.345 | 531 | Ferocity, Hit and Run, Inexorable Critical, Concentrated Area, Elemental Armament II |  |
| Decompose | 64.547 | 0,98 | 4.831 | 312 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Tear Through Reality | 64.497 | 1,06 | 4.695 | 303 | Poison II, Inexorable Critical, Concentrated Area, Cooldown Recovery II, Overextend |  |
| Rapid Shot | 60.389 | 0,87 | 5.420 | 327 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Rain of Arrows | 60.125 | 1,03 | 4.167 | 251 | Concentrated Area, Hourglass, Inexorable Critical, Brutality II, Deliberation |  cond. |
| Flame Breath | 56.671 | 0,99 | 5.334 | 302 | Fire Penetration II, Ferocity, Concentrated Area, Elemental Armament II, Fire Attunement |  cond. |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 306.051 | 1,06 | 4.075 | 1.247 | Bleed II, Brutality II, Concentrated Area, Deliberation, Ferocity |  |
| Anchor Drop | 275.384 | 1,08 | 4.918 | 1.354 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Acidic Concoction | 236.943 | 0,86 | 5.135 | 1.217 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Hammer of the Gods | 164.180 | 0,90 | 5.089 | 835 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Molten Crash | 110.850 | 1,13 | 5.947 | 659 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Aftershock II |  |
| Decompose | 62.397 | 0,95 | 4.716 | 294 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Flame Breath | 55.487 | 0,97 | 5.461 | 303 | Fire Penetration II, Ferocity, Concentrated Area, Elemental Armament II, Fire Attunement |  cond. |
| Shield Wall | 52.962 | 1,07 | 6.674 | 353 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Fangs of Agnar | 49.825 | 0,97 | 5.022 | 250 | Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Armament II, Elemental Focus |  |
| Plasma Blast | 45.171 | 1,16 | 5.365 | 242 | Bleed III, Ferocity, Hit and Run, Deliberation, Close Combat II |  |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 287.726 | 1,00 | 4.509 | 1.297 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Explosive Concoction | 157.398 | 0,91 | 5.118 | 806 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Molten Crash | 110.096 | 1,13 | 5.530 | 609 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Aftershock II |  |
| Eviscerate | 93.507 | 0,78 | 5.118 | 479 | Brutality II, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Fulminating Concoction | 83.840 | 0,88 | 5.098 | 427 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Supporting Fire | 69.651 | 1,42 | 7.689 | 536 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Skyfall | 64.763 | 1,16 | 5.069 | 328 | Considered Casting, Inexorable Critical, Concentrated Area, Extraction, Cold Attunement |  cond. |
| Fangs of Agnar | 61.853 | 1,20 | 5.076 | 314 | Inexorable Critical, Concentrated Area, Elemental Armament II, Elemental Focus, Cold Attunement |  |
| Tear Through Reality | 57.563 | 0,95 | 5.034 | 290 | Cooldown Recovery II, Inexorable Critical, Scouring Flame, Concentrated Area, Eternal Flame II |  |
| Rain of Arrows | 53.476 | 0,92 | 4.752 | 254 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 421.186 | 1,53 | 5.118 | 2.156 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Detonate Dead | 370.147 | 1,29 | 4.048 | 1.499 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Ferocity |  |
| Anchor Drop | 248.311 | 0,97 | 4.536 | 1.126 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Cooldown Recovery II |  |
| Explosive Concoction | 183.015 | 1,06 | 5.844 | 1.070 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Hammer of the Gods | 178.535 | 0,97 | 4.638 | 828 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Arohongui's Bloodmoon | 165.943 | 1,22 | 3.955 | 656 | Inexorable Critical, Ferocity, Extraction, Concentrated Area, Deliberation |  |
| Eviscerate | 136.335 | 1,14 | 4.710 | 642 | Pure Brutality, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |
| Fulminating Concoction | 107.455 | 1,13 | 5.778 | 621 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Spiral Volley | 100.616 | 1,00 | 4.283 | 431 | Bleed II, Brutality II, Heightened Charges, Ballistics, Close Combat II |  cond. |
| Shattering Concoction | 92.607 | 0,88 | 5.032 | 466 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 341.378 | 1,24 | 4.748 | 1.621 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 256.650 | 1,18 | 4.477 | 1.149 | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Hammer of the Gods | 193.181 | 1,05 | 4.498 | 869 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Eviscerate | 145.328 | 1,21 | 4.481 | 651 | Pure Brutality, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |
| Arohongui's Bloodmoon | 125.427 | 0,92 | 3.898 | 489 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Fulminating Concoction | 95.112 | 1,00 | 5.359 | 510 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Oil Barrage | 86.864 | 0,98 | 4.575 | 397 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rapid Shot | 74.395 | 1,07 | 4.759 | 354 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Infernal Step | 68.931 | 1,03 | 4.481 | 309 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Rain of Arrows | 59.211 | 1,02 | 4.032 | 239 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 281.962 | 0,98 | 4.497 | 1.268 | Ferocity, Concentrated Area, Bleed III, Brutality II, Deliberation |  |
| Explosive Concoction | 174.344 | 1,01 | 5.084 | 886 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Molten Crash | 117.825 | 1,20 | 5.494 | 647 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Aftershock II |  |
| Eviscerate | 95.242 | 0,79 | 5.084 | 484 | Brutality II, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Fulminating Concoction | 94.778 | 1,00 | 5.064 | 480 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Supporting Fire | 69.651 | 1,42 | 7.682 | 535 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Tear Through Reality | 59.499 | 0,98 | 5.000 | 298 | Cooldown Recovery II, Inexorable Critical, Scouring Flame, Concentrated Area, Eternal Flame II |  |
| Fangs of Agnar | 56.385 | 1,09 | 5.042 | 284 | Inexorable Critical, Concentrated Area, Elemental Armament II, Elemental Focus, Cold Attunement |  |
| Skyfall | 55.432 | 0,99 | 5.053 | 280 | Considered Casting, Concentrated Area, Inexorable Critical, Extraction, Cold Attunement |  cond. |
| Rain of Arrows | 49.297 | 0,85 | 4.700 | 232 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 258.052 | 0,90 | 4.542 | 1.172 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Molten Crash | 125.226 | 1,28 | 5.863 | 734 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Hammer of the Gods | 120.439 | 0,66 | 5.267 | 634 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Supercharged Slam | 68.337 | 1,08 | 5.007 | 342 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Spiral Volley | 58.950 | 0,59 | 4.560 | 269 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Tear Through Reality | 58.238 | 0,96 | 4.986 | 290 | Inexorable Critical, Concentrated Area, Scouring Flame, Eternal Flame II, Cooldown Recovery II |  |
| Fulminating Concoction | 51.516 | 0,54 | 5.231 | 270 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Firestorm | 40.668 | 1,29 | 4.383 | 178 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Flicker Strike | 39.998 | 0,80 | 4.559 | 182 | Bleed III, Brutality II, Concentrated Area, Hourglass, Heavy Swing |  cond. |
| Bursting Fen Toad | 39.973 | 0,81 | 5.032 | 201 | Bleed II, Brutality II, Concentrated Area, Heft, Close Combat II |  |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 356.975 | 1,29 | 4.624 | 1.651 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Bleeding Concoction | 267.705 | 1,23 | 4.358 | 1.167 | Concentrated Area, Pure Brutality, Inexorable Critical, Deep Cuts II, Heft |  |
| Hammer of the Gods | 194.564 | 1,06 | 4.382 | 853 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Eviscerate | 145.640 | 1,22 | 4.364 | 636 | Pure Brutality, Heavy Swing, Close Combat II, Heft, Heightened Charges |  cond. |
| Arohongui's Bloodmoon | 133.073 | 0,98 | 3.797 | 505 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Fulminating Concoction | 100.778 | 1,06 | 5.220 | 526 | Ferocity, Hit and Run, Elemental Penetration, Concentrated Area, Elemental Armament II |  |
| Oil Barrage | 91.008 | 1,03 | 4.456 | 406 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rapid Shot | 78.500 | 1,13 | 4.632 | 364 | Fresh Clip, Ferocity, Hit and Run, Fire Penetration II, Fire Attunement |  |
| Infernal Step | 70.368 | 1,05 | 4.364 | 307 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Rain of Arrows | 61.707 | 1,06 | 3.931 | 243 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Bleeding Concoction | 169.328 | 0,78 | 5.067 | 858 | Concentrated Area, Pure Brutality, Heft, Deep Cuts II, Swift Affliction II |  |
| Explosive Concoction | 128.703 | 0,75 | 5.675 | 730 | Ferocity, Hit and Run, Concentrated Area, Elemental Penetration, Elemental Armament II |  |
| Eviscerate | 119.819 | 1,00 | 5.298 | 635 | Pure Brutality, Heavy Swing, Close Combat II, Runic Infusion, Heft |  cond. |
| Supporting Fire | 71.757 | 1,47 | 8.441 | 606 | Commandment, Bidding II, Bleed III, Concentrated Area, Brutality II |  |
| Oil Barrage | 68.749 | 0,78 | 5.170 | 355 | Bleed III, Concentrated Area, Pure Brutality, Ferocity, Hit and Run |  cond. |
| Wild Protector | 53.873 | 1,20 | 8.188 | 441 | Feeding Frenzy II, Bleed III, Brutality II, Heavy Swing, Heft |  |
| Rapid Shot | 48.443 | 0,70 | 5.572 | 270 | Fresh Clip, Ferocity, Hit and Run, Fire Attunement, Elemental Penetration |  |
| Ember Fusillade | 45.204 | 1,34 | 5.978 | 270 | Ferocity, Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation |  |
| Boneshatter | 38.149 | 0,81 | 5.027 | 192 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Kelari's Malediction | 36.015 | 1,04 | 7.952 | 286 | Bleed III, Concentrated Area, Brutality II, Heft, Hulking Minions |  |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Acidic Concoction | 233.711 | 0,85 | 4.559 | 1.065 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Anchor Drop | 233.563 | 0,92 | 4.604 | 1.075 | Bleed II, Heavy Swing, Cooldown Recovery II, Pure Brutality, Concentrated Area |  |
| Arohongui's Bloodmoon | 128.464 | 0,94 | 3.814 | 490 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Spiral Volley | 98.380 | 0,98 | 3.993 | 393 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Fulminating Concoction | 93.666 | 0,98 | 4.862 | 455 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Molten Crash | 69.894 | 0,71 | 5.337 | 373 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Decompose | 62.397 | 0,95 | 4.547 | 284 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Infernal Step | 57.573 | 0,86 | 4.811 | 277 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Flame Breath | 54.744 | 0,96 | 4.711 | 258 | Elemental Penetration, Ferocity, Concentrated Area, Elemental Armament II, Elemental Focus |  cond. |
| Rain of Arrows | 54.306 | 0,93 | 4.037 | 219 | Concentrated Area, Hourglass, Fire Attunement, Deliberation, Close Combat II |  cond. |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 381.161 | 1,32 | 4.997 | 1.905 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Molten Crash | 231.163 | 2,36 | 6.462 | 1.494 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Hammer of the Gods | 198.404 | 1,08 | 5.859 | 1.163 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Supercharged Slam | 124.070 | 1,97 | 5.540 | 687 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Tear Through Reality | 98.937 | 1,63 | 5.541 | 548 | Inexorable Critical, Scouring Flame, Eternal Flame II, Concentrated Area, Overextend |  |
| Spiral Volley | 93.345 | 0,93 | 5.042 | 471 | Bleed III, Brutality II, Heightened Charges, Inexorable Critical, Poison II |  cond. |
| Fulminating Concoction | 73.669 | 0,77 | 5.845 | 431 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Inexorable Critical |  |
| Bursting Fen Toad | 67.017 | 1,36 | 5.592 | 375 | Bleed II, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Flicker Strike | 62.258 | 1,25 | 5.073 | 316 | Bleed III, Brutality II, Concentrated Area, Hourglass, Heavy Swing |  cond. |
| Firestorm | 54.635 | 1,74 | 4.820 | 263 | Fire Penetration II, Considered Casting, Concentrated Area, Inexorable Critical, Fire Attunement |  |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 258.052 | 0,90 | 4.400 | 1.135 | Bleed III, Ferocity, Concentrated Area, Pure Brutality, Inexorable Critical |  |
| Molten Crash | 119.335 | 1,22 | 5.687 | 679 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Fire Attunement |  |
| Hammer of the Gods | 117.236 | 0,64 | 5.098 | 598 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Ferocity |  cond. |
| Supercharged Slam | 66.403 | 1,05 | 4.850 | 322 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Spiral Volley | 58.950 | 0,59 | 4.413 | 260 | Bleed III, Brutality II, Heightened Charges, Hit and Run, Inexorable Critical |  cond. |
| Tear Through Reality | 55.677 | 0,92 | 4.830 | 269 | Inexorable Critical, Concentrated Area, Scouring Flame, Eternal Flame II, Cooldown Recovery II |  |
| Fulminating Concoction | 51.264 | 0,54 | 5.060 | 259 | Elemental Penetration, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Bursting Fen Toad | 39.973 | 0,81 | 4.873 | 195 | Bleed II, Brutality II, Concentrated Area, Heft, Close Combat II |  |
| Firestorm | 39.659 | 1,26 | 4.249 | 169 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Flicker Strike | 38.968 | 0,78 | 4.435 | 173 | Bleed III, Brutality II, Concentrated Area, Hourglass, Heavy Swing |  cond. |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Anchor Drop | 255.116 | 1,00 | 4.604 | 1.174 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Acidic Concoction | 246.011 | 0,89 | 4.992 | 1.228 | Poison II, Ferocity, Hit and Run, Concentrated Area, Brutality II |  |
| Arohongui's Bloodmoon | 135.225 | 0,99 | 4.119 | 557 | Extraction, Ferocity, Inexorable Critical, Concentrated Area, Elemental Penetration |  |
| Spiral Volley | 103.557 | 1,03 | 4.443 | 460 | Bleed II, Brutality II, Heightened Charges, Close Combat II, Hit and Run |  cond. |
| Fulminating Concoction | 98.596 | 1,04 | 5.353 | 528 | Ferocity, Hit and Run, Concentrated Area, Elemental Armament II, Elemental Focus |  |
| Molten Crash | 73.572 | 0,75 | 6.106 | 449 | Fire Penetration II, Ferocity, Hit and Run, Aftershock II, Concentrated Area |  |
| Decompose | 62.397 | 0,95 | 4.847 | 302 | Deadly Poison II, Brutality II, Concentrated Area, Swift Affliction I, Controlled Destruction |  |
| Infernal Step | 60.604 | 0,91 | 5.254 | 318 | Fire Penetration II, Ferocity, Hit and Run, Concentrated Area, Elemental Armament II |  |
| Flame Breath | 57.625 | 1,01 | 5.167 | 298 | Elemental Penetration, Ferocity, Concentrated Area, Elemental Armament II, Elemental Focus |  cond. |
| Rain of Arrows | 57.179 | 0,98 | 4.037 | 231 | Concentrated Area, Hourglass, Fire Attunement, Deliberation, Close Combat II |  cond. |

