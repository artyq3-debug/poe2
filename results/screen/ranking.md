# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **2981 de 2981** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 4995. Habilidades sin daño propio (auras, buffs, etc.): 126.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Assassin | Hammer of the Gods | 201.033 | 4.371 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Titan | Hammer of the Gods | 191.147 | 5.496 | 2422 | 0 | Ruination Maul | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Amazon | Hammer of the Gods | 170.416 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Spirit Walker | Hammer of the Gods | 168.742 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Ritualist | Hammer of the Gods | 167.230 | 4.124 | 1944 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Pathfinder | Hammer of the Gods | 161.417 | 4.147 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Infiltrator | Hammer of the Gods | 156.188 | 4.385 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Deadeye | Hammer of the Gods | 155.022 | 3.981 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Acolyte of Chayula | Hammer of the Gods | 152.710 | 4.922 | 1985 | 186 | Ruination Maul | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  cond. |
| Gemling Legionnaire | Hammer of the Gods | 142.499 | 5.002 | 2230 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Master at Arms | Hammer of the Gods | 139.151 | 4.514 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Knight | Hammer of the Gods | 135.788 | 4.493 | 1961 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Witchhunter | Hammer of the Gods | 132.158 | 4.888 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Tactician | Hammer of the Gods | 125.550 | 4.445 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Smith of Kitava | Hammer of the Gods | 118.739 | 4.807 | 2096 | 0 | Ruination Maul | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Warbringer | Hammer of the Gods | 115.470 | 4.787 | 2075 | 0 | Ruination Maul | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Invoker | Hammer of the Gods | 108.901 | 5.005 | 1985 | 214 | Ruination Maul | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  cond. |
| Martial Artist | Hammer of the Gods | 102.484 | 5.027 | 1995 | 214 | Ruination Maul | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Acolyte of Chayula | Rain of Arrows | 102.328 | 3.943 | 1691 | 169 | Fanatic Bow | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |  cond. |
| Oracle | Hammer of the Gods | 97.557 | 5.056 | 2098 | 152 | Ruination Maul | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  cond. |
| Shaman | Hammer of the Gods | 95.741 | 5.022 | 2098 | 167 | Ruination Maul | Bleed III, Inexorable Critical, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Lich | Hammer of the Gods | 93.856 | 5.185 | 2030 | 674 | Ruination Maul | Poison II, Bleed III, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Acolyte of Chayula | Oil Barrage | 92.428 | 4.740 | 1995 | 186 | Maji Talisman | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Brutality II |  cond. |
| Blood Mage | Hammer of the Gods | 87.613 | 208054 | 2257 | 539 | Ruination Maul | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  EHP? cond. |
| Chronomancer | Hammer of the Gods | 87.042 | 4.967 | 1985 | 539 | Ruination Maul | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Stormweaver | Hammer of the Gods | 85.524 | 4.967 | 1985 | 539 | Ruination Maul | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Disciple of Varashta | Hammer of the Gods | 85.524 | 6.038 | 1985 | 674 | Ruination Maul | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Infernalist | Hammer of the Gods | 85.488 | 4.825 | 2200 | 979 | Ruination Maul | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Assassin | Oil Barrage | 85.048 | 4.696 | 1974 | 186 | Maji Talisman | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Titan | Supercharged Slam | 75.971 | 5.364 | 2357 | 0 | Ruination Maul | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Titan | Oil Barrage | 71.006 | 5.498 | 2410 | 0 | Maji Talisman | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Invoker | Oil Barrage | 69.402 | 4.824 | 1995 | 214 | Maji Talisman | Bleed III, Inexorable Critical, Concentrated Area, Hit and Run, Brutality II |  cond. |
| Infiltrator | Oil Barrage | 68.621 | 4.710 | 1974 | 186 | Maji Talisman | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Assassin | Rain of Arrows | 68.215 | 3.943 | 1691 | 169 | Fanatic Bow | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Martial Artist | Oil Barrage | 67.686 | 4.847 | 2006 | 214 | Maji Talisman | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Hit and Run |  cond. |
| Gemling Legionnaire | Supercharged Slam | 65.821 | 5.047 | 2251 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Gemling Legionnaire | Oil Barrage | 65.210 | 4.741 | 2087 | 0 | Maji Talisman | Bleed III, Concentrated Area, Brutality II, Heft, Hit and Run |  cond. |
| Gemling Legionnaire | Rain of Arrows | 64.917 | 4.151 | 1807 | 0 | Fanatic Bow | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Spirit Walker | Supercharged Slam | 64.772 | 4.142 | 1953 | 0 | Ruination Maul | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Amazon | Supercharged Slam | 64.555 | 4.187 | 1953 | 0 | Ruination Maul | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |

## Habilidades de cadáver (DPS optimista: supone cadáveres siempre disponibles)

| Ascensión | Habilidad | DPS | EHP | Soportes |  |
|---|---|---|---|---|---|
| Gemling Legionnaire | Detonate Dead | 341.067 | 3.994 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Titan | Detonate Dead | 329.128 | 4.728 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Acolyte of Chayula | Detonate Dead | 326.636 | 4.225 | Concentrated Area, Inexorable Critical, Bleed III, Deliberation, Brutality II |  |
| Infernalist | Detonate Dead | 317.829 | 6.132 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Witchhunter | Detonate Dead | 310.278 | 4.318 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Spirit Walker | Detonate Dead | 298.896 | 3.730 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Pathfinder | Detonate Dead | 296.257 | 3.861 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Amazon | Detonate Dead | 296.257 | 3.730 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Ritualist | Detonate Dead | 295.770 | 3.832 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Master at Arms | Detonate Dead | 294.764 | 3.938 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?») ni las de cadáver.

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Titan | Hammer of the Gods | 1.051 | 191.147 | 5.496 |  cond. |
| Assassin | Hammer of the Gods | 879 | 201.033 | 4.371 |  cond. |
| Acolyte of Chayula | Hammer of the Gods | 752 | 152.710 | 4.922 |  cond. |
| Gemling Legionnaire | Hammer of the Gods | 713 | 142.499 | 5.002 |  cond. |
| Ritualist | Hammer of the Gods | 690 | 167.230 | 4.124 |  cond. |
| Infiltrator | Hammer of the Gods | 685 | 156.188 | 4.385 |  cond. |
| Amazon | Hammer of the Gods | 684 | 170.416 | 4.013 |  cond. |
| Spirit Walker | Hammer of the Gods | 677 | 168.742 | 4.013 |  cond. |
| Pathfinder | Hammer of the Gods | 669 | 161.417 | 4.147 |  cond. |
| Witchhunter | Hammer of the Gods | 646 | 132.158 | 4.888 |  cond. |
| Master at Arms | Hammer of the Gods | 628 | 139.151 | 4.514 |  cond. |
| Deadeye | Hammer of the Gods | 617 | 155.022 | 3.981 |  cond. |
| Knight | Hammer of the Gods | 610 | 135.788 | 4.493 |  cond. |
| Smith of Kitava | Hammer of the Gods | 571 | 118.739 | 4.807 |  cond. |
| Tactician | Hammer of the Gods | 558 | 125.550 | 4.445 |  cond. |
| Warbringer | Hammer of the Gods | 553 | 115.470 | 4.787 |  cond. |
| Invoker | Hammer of the Gods | 545 | 108.901 | 5.005 |  cond. |
| Disciple of Varashta | Hammer of the Gods | 516 | 85.524 | 6.038 |  cond. |
| Martial Artist | Hammer of the Gods | 515 | 102.484 | 5.027 |  cond. |
| Oracle | Hammer of the Gods | 493 | 97.557 | 5.056 |  cond. |
| Lich | Hammer of the Gods | 487 | 93.856 | 5.185 |  cond. |
| Shaman | Hammer of the Gods | 481 | 95.741 | 5.022 |  cond. |
| Acolyte of Chayula | Oil Barrage | 438 | 92.428 | 4.740 |  cond. |
| Chronomancer | Hammer of the Gods | 432 | 87.042 | 4.967 |  cond. |
| Stormweaver | Hammer of the Gods | 425 | 85.524 | 4.967 |  cond. |
| Infernalist | Hammer of the Gods | 413 | 85.488 | 4.825 |  cond. |
| Titan | Supercharged Slam | 407 | 75.971 | 5.364 |  |
| Acolyte of Chayula | Rain of Arrows | 403 | 102.328 | 3.943 |  cond. |
| Assassin | Oil Barrage | 399 | 85.048 | 4.696 |  cond. |
| Titan | Oil Barrage | 390 | 71.006 | 5.498 |  cond. |
| Infernalist | Firestorm | 363 | 50.068 | 7.243 |  |
| Invoker | Oil Barrage | 335 | 69.402 | 4.824 |  cond. |
| Gemling Legionnaire | Supercharged Slam | 332 | 65.821 | 5.047 |  |
| Martial Artist | Oil Barrage | 328 | 67.686 | 4.847 |  cond. |
| Infiltrator | Oil Barrage | 323 | 68.621 | 4.710 |  cond. |
| Gemling Legionnaire | Oil Barrage | 309 | 65.210 | 4.741 |  cond. |
| Lich | Firestorm | 304 | 47.776 | 6.370 |  |
| Witchhunter | Supercharged Slam | 292 | 59.453 | 4.904 |  |
| Acolyte of Chayula | Plasma Blast | 287 | 54.435 | 5.268 |  |
| Master at Arms | Supercharged Slam | 285 | 62.639 | 4.543 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Gemling Legionnaire | 191 | 341.067 | Detonate Dead | 142.499 | Hammer of the Gods | 1.362 | Detonate Dead |
| Titan | 190 | 329.128 | Detonate Dead | 191.147 | Hammer of the Gods | 1.556 | Detonate Dead |
| Acolyte of Chayula | 195 | 326.636 | Detonate Dead | 152.710 | Hammer of the Gods | 1.380 | Detonate Dead |
| Infernalist | 192 | 317.829 | Detonate Dead | 85.488 | Hammer of the Gods | 1.949 | Detonate Dead |
| Witchhunter | 191 | 310.278 | Detonate Dead | 132.158 | Hammer of the Gods | 1.340 | Detonate Dead |
| Spirit Walker | 193 | 298.896 | Detonate Dead | 168.742 | Hammer of the Gods | 1.115 | Detonate Dead |
| Pathfinder | 195 | 296.257 | Detonate Dead | 161.417 | Hammer of the Gods | 1.144 | Detonate Dead |
| Amazon | 191 | 296.257 | Detonate Dead | 170.416 | Hammer of the Gods | 1.105 | Detonate Dead |
| Ritualist | 192 | 295.770 | Detonate Dead | 167.230 | Hammer of the Gods | 1.133 | Detonate Dead |
| Tactician | 191 | 294.764 | Detonate Dead | 125.550 | Hammer of the Gods | 1.137 | Detonate Dead |
| Master at Arms | 195 | 294.764 | Detonate Dead | 139.151 | Hammer of the Gods | 1.161 | Detonate Dead |
| Knight | 191 | 294.764 | Detonate Dead | 135.788 | Hammer of the Gods | 1.173 | Detonate Dead |
| Deadeye | 192 | 292.039 | Detonate Dead | 155.022 | Hammer of the Gods | 1.078 | Detonate Dead |
| Blood Mage | 192 | 274.692 | Detonate Dead | 87.613 | Hammer of the Gods | — (EHP no fiable) |  |
| Assassin | 190 | 258.017 | Detonate Dead | 201.033 | Hammer of the Gods | 1.090 | Detonate Dead |
| Oracle | 192 | 237.701 | Detonate Dead | 97.557 | Hammer of the Gods | 1.058 | Detonate Dead |
| Shaman | 191 | 230.921 | Detonate Dead | 95.741 | Hammer of the Gods | 1.025 | Detonate Dead |
| Invoker | 193 | 229.690 | Detonate Dead | 108.901 | Hammer of the Gods | 988 | Detonate Dead |
| Warbringer | 192 | 222.312 | Detonate Dead | 115.470 | Hammer of the Gods | 926 | Detonate Dead |
| Smith of Kitava | 193 | 222.312 | Detonate Dead | 118.739 | Hammer of the Gods | 923 | Detonate Dead |
| Infiltrator | 192 | 210.443 | Detonate Dead | 156.188 | Hammer of the Gods | 892 | Detonate Dead |
| Lich | 190 | 209.293 | Detonate Dead | 93.856 | Hammer of the Gods | 1.233 | Detonate Dead |
| Martial Artist | 193 | 209.238 | Detonate Dead | 102.484 | Hammer of the Gods | 905 | Detonate Dead |
| Stormweaver | 191 | 205.438 | Detonate Dead | 85.524 | Hammer of the Gods | 1.121 | Detonate Dead |
| Chronomancer | 194 | 191.067 | Detonate Dead | 87.042 | Hammer of the Gods | 1.043 | Detonate Dead |
| Disciple of Varashta | 193 | 186.065 | Detonate Dead | 85.524 | Hammer of the Gods | 1.337 | Detonate Dead |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Ritualist | Explosive Grenade | 2,93 | 21.457 | 4.672 | Bleed III, Concentrated Area, Fire Attunement, Elemental Armament II, Deliberation |
| Acolyte of Chayula | Herald of Blood | 2,91 | 17.240 | 4.321 | Poison II, Deadly Herald, Close Combat II, Brutality II, Bleed II |
| Acolyte of Chayula | Poisonburst Arrow | 2,83 | 61.477 | 3.792 | Poison II, Inexorable Critical, Hit and Run, Deliberation, Close Combat II |
| Acolyte of Chayula | Gas Arrow | 2,70 | 21.107 | 3.792 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Deliberation |
| Acolyte of Chayula | Tempest Flurry | 2,67 | 24.643 | 3.917 | Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II, Elemental Penetration |
| Acolyte of Chayula | Freezing Salvo | 2,66 | 21.316 | 4.412 | Hit and Run, Concentrated Area, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Magnetic Salvo | 2,62 | 11.530 | 4.092 | Poison II, Hit and Run, Ballistics, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Glacial Cascade | 2,53 | 13.481 | 4.224 | Hit and Run, Inexorable Critical, Concentrated Area, Deliberation, Close Combat II |
| Acolyte of Chayula | Cyclone | 2,45 | 13.591 | 5.100 | Hit and Run, Deliberation, Close Combat II, Inexorable Critical, Chaos Attunement |
| Acolyte of Chayula | Lightning Rod | 2,42 | 15.294 | 4.412 | Hit and Run, Concentrated Area, Deliberation, Close Combat II, Heavy Projectiles II |
| Assassin | Herald of Blood | 2,39 | 14.144 | 4.278 | Poison II, Deadly Herald, Brutality II, Bleed II, Close Combat II |
| Acolyte of Chayula | Toxic Growth | 2,33 | 12.330 | 3.960 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Close Combat II |
| Acolyte of Chayula | Storm Wave | 2,33 | 32.362 | 4.092 | Hit and Run, Concentrated Area, Inexorable Critical, Deliberation, Close Combat II |
| Acolyte of Chayula | Spiral Volley | 2,30 | 30.737 | 3.792 | Poison II, Inexorable Critical, Hit and Run, Close Combat II, Ballistics |
| Acolyte of Chayula | Vine Arrow | 2,28 | 38.796 | 4.092 | Poison II, Inexorable Critical, Hit and Run, Ballistics, Deliberation |
| Acolyte of Chayula | Ice Shot | 2,28 | 34.897 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Inexorable Critical |
| Acolyte of Chayula | Shadow Assault | 2,25 | 17.257 | 3.792 | Poison II, Inexorable Critical, Runic Infusion, Close Combat II, Brutality II |
| Acolyte of Chayula | Blade of Night | 2,22 | 19.639 | 4.181 | Poison II, Inexorable Critical, Runic Infusion, Close Combat II, Hit and Run |
| Acolyte of Chayula | Falling Thunder | 2,22 | 32.553 | 3.834 | Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II, Poison II |
| Acolyte of Chayula | Shockchain Arrow | 2,17 | 18.555 | 4.412 | Hit and Run, Deliberation, Poison II, Close Combat II, Inexorable Critical |
| Acolyte of Chayula | Ice Strike | 2,17 | 34.828 | 4.455 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Overextend |
| Acolyte of Chayula | Escape Shot | 2,16 | 13.474 | 4.007 | Concentrated Area, Inexorable Critical, Close Combat II, Ballistics, Chaos Attunement |
| Acolyte of Chayula | Lightning Arrow | 2,15 | 27.564 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Chaos Attunement |
| Acolyte of Chayula | Blood Hunt | 2,13 | 26.209 | 3.960 | Poison II, Concentrated Area, Hit and Run, Inexorable Critical, Close Combat II |
| Assassin | Nightmare | 2,11 | 10.586 | 3.792 | Bleed II, Poison II, Inexorable Critical, Brutality II, Heft |
| Acolyte of Chayula | Nightmare | 2,11 | 10.574 | 3.840 | Poison II, Bleed II, Inexorable Critical, Overextend, Runic Infusion |
| Acolyte of Chayula | Electrocuting Arrow | 2,10 | 34.338 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Inexorable Critical |
| Acolyte of Chayula | Cobra Lash | 2,10 | 24.232 | 3.877 | Poison II, Inexorable Critical, Deliberation, Runic Infusion, Brutality II |
| Acolyte of Chayula | Rain of Arrows | 2,09 | 102.328 | 3.943 | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Rapid Shot | 2,09 | 36.808 | 5.410 | Hit and Run, Fire Penetration II, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Molten Blast | 2,08 | 25.448 | 4.818 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Fire Penetration II |
| Ritualist | Detonating Arrow | 2,06 | 18.972 | 3.956 | Bleed III, Hit and Run, Ballistics, Close Combat II, Fire Penetration II |
| Lich | Skeletal Brute | 2,04 | 14.446 | 7.125 | Bleed III, Feeding Frenzy II, Brutality II, Poison II, Heavy Swing |
| Acolyte of Chayula | Lunar Assault | 2,02 | 14.003 | 4.841 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Cold Attunement |
| Acolyte of Chayula | Wave of Frost | 1,99 | 16.876 | 4.270 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Elemental Penetration |
| Acolyte of Chayula | Essence Drain | 1,99 | 17.379 | 4.792 | Controlled Destruction, Deliberation, Extraction, Considered Casting, Heavy Projectiles II |
| Acolyte of Chayula | Tornado Shot | 1,98 | 26.953 | 3.916 | Hit and Run, Concentrated Area, Inexorable Critical, Deliberation, Close Combat II |
| Acolyte of Chayula | Armour Piercing Rounds | 1,98 | 24.168 | 4.719 | Bleed III, Hit and Run, Inexorable Critical, Deliberation, Close Combat II |
| Assassin | Toxic Growth | 1,98 | 10.456 | 3.792 | Poison II, Inexorable Critical, Concentrated Area, Brutality II, Hit and Run |
| Titan | Cluster Grenade | 1,96 | 20.180 | 5.420 | Bleed III, Brutality II, Concentrated Area, Heft, Deliberation |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 326.636 | 1,15 | 4.225 | 1.380 | Concentrated Area, Inexorable Critical, Bleed III, Deliberation, Brutality II |  |
| Hammer of the Gods | 152.710 | 1,19 | 4.922 | 752 | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  cond. |
| Rain of Arrows | 102.328 | 2,09 | 3.943 | 403 | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |  cond. |
| Oil Barrage | 92.428 | 1,63 | 4.740 | 438 | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Brutality II |  cond. |
| Poisonburst Arrow | 61.477 | 2,83 | 3.792 | 233 | Poison II, Inexorable Critical, Hit and Run, Deliberation, Close Combat II |  |
| Supercharged Slam | 55.730 | 1,06 | 4.504 | 251 | Bleed III, Concentrated Area, Inexorable Critical, Heavy Swing, Brutality II |  |
| Plasma Blast | 54.435 | 1,85 | 5.268 | 287 | Hit and Run, Deliberation, Close Combat II, Ballistics, Double Barrel III |  |
| Firestorm | 51.334 | 1,68 | 4.441 | 228 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Inexorable Critical |  |
| Vaulting Impact | 45.328 | 1,39 | 4.181 | 190 | Poison II, Inexorable Critical, Concentrated Area, Bleed II, Hit and Run |  |
| Wind Blast | 43.682 | 1,36 | 4.358 | 190 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Close Combat II |  |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 1,05 | 3.730 | 1.105 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 170.416 | 1,32 | 4.013 | 684 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Supercharged Slam | 64.555 | 1,23 | 4.187 | 270 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 62.156 | 1,27 | 3.625 | 225 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Oil Barrage | 57.308 | 1,01 | 4.382 | 251 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Devour | 41.911 | 1,32 | 4.079 | 171 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 40.609 | 1,26 | 3.604 | 146 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Flicker Strike | 39.875 | 1,42 | 3.604 | 144 | Bleed II, Inexorable Critical, Concentrated Area, Hourglass, Pure Brutality |  cond. |
| Wind Serpent's Fury | 39.329 | 1,20 | 3.774 | 148 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Vaulting Impact | 38.607 | 1,18 | 3.604 | 139 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 258.017 | 0,91 | 4.225 | 1.090 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 201.033 | 1,56 | 4.371 | 879 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Oil Barrage | 85.048 | 1,50 | 4.696 | 399 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rain of Arrows | 68.215 | 1,39 | 3.943 | 269 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Supercharged Slam | 58.403 | 1,11 | 4.405 | 257 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Wind Serpent's Fury | 51.283 | 1,57 | 4.093 | 210 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Boneshatter | 51.134 | 1,44 | 4.371 | 223 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 48.455 | 1,48 | 3.960 | 192 | Bleed II, Poison II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Poisonburst Arrow | 40.983 | 1,89 | 3.792 | 155 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Wind Blast | 39.867 | 1,24 | 4.181 | 167 | Poison II, Inexorable Critical, Bleed II, Concentrated Area, Brutality II |  |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 274.692 | 0,97 | 208054 | 57.151 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  EHP? |
| Hammer of the Gods | 87.613 | 0,68 | 208054 | 18.228 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  EHP? cond. |
| Firestorm | 46.442 | 1,52 | 208054 | 9.663 | Considered Casting, Extraction, Concentrated Area, Inexorable Critical, Hourglass |  EHP? |
| Oil Barrage | 45.438 | 0,80 | 208054 | 9.454 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  EHP? cond. |
| Rain of Arrows | 39.646 | 0,81 | 208054 | 8.248 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  EHP? cond. |
| Supercharged Slam | 37.459 | 0,71 | 208054 | 7.794 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  EHP? |
| Bone Cage | 29.292 | 0,91 | 208054 | 6.094 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  EHP? |
| Sunder | 25.699 | 0,92 | 208054 | 5.347 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  EHP? |
| Boneshatter | 24.479 | 0,69 | 208054 | 5.093 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Inexorable Critical |  EHP? |
| Devour | 23.572 | 0,74 | 208054 | 4.904 | Bleed III, Concentrated Area, Pure Brutality, Hit and Run, Heavy Swing |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 191.067 | 0,67 | 5.457 | 1.043 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 87.042 | 0,68 | 4.967 | 432 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Oil Barrage | 45.938 | 0,81 | 5.410 | 249 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 30.776 | 1,01 | 5.887 | 181 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 27.962 | 0,87 | 5.153 | 144 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 26.677 | 1,19 | 5.112 | 136 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Cold Mastery |  |
| Boneshatter | 26.075 | 0,73 | 4.967 | 130 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Ember Fusillade | 25.499 | 1,24 | 5.558 | 142 | Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation, Extraction |  |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 292.039 | 1,03 | 3.690 | 1.078 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 155.022 | 1,20 | 3.981 | 617 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Oil Barrage | 61.849 | 1,09 | 4.256 | 263 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  cond. |
| Supercharged Slam | 58.172 | 1,11 | 4.156 | 242 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.970 | 0,98 | 3.836 | 184 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 37.105 | 1,04 | 4.419 | 164 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 35.758 | 1,10 | 3.725 | 133 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Devour | 35.575 | 1,12 | 4.091 | 146 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Plasma Blast | 34.453 | 1,17 | 4.453 | 153 | Hit and Run, Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus |  |
| Vaulting Impact | 34.225 | 1,05 | 3.522 | 121 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 186.065 | 0,66 | 7.184 | 1.337 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.524 | 0,66 | 6.038 | 516 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Oil Barrage | 44.813 | 0,79 | 6.139 | 275 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 6.013 | 235 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 6.009 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 30.750 | 1,00 | 7.448 | 229 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 27.297 | 0,85 | 6.907 | 189 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 25.864 | 1,15 | 6.859 | 177 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Cold Mastery |  |
| Boneshatter | 25.778 | 0,72 | 6.038 | 156 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Sunder | 25.497 | 0,92 | 6.226 | 159 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Runic Infusion |  |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 341.067 | 1,20 | 3.994 | 1.362 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 142.499 | 1,11 | 5.002 | 713 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Supercharged Slam | 65.821 | 1,25 | 5.047 | 332 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 65.210 | 1,15 | 4.741 | 309 | Bleed III, Concentrated Area, Brutality II, Heft, Hit and Run |  cond. |
| Rain of Arrows | 64.917 | 1,32 | 4.151 | 269 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 46.419 | 1,31 | 4.752 | 221 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Bone Cage | 43.717 | 1,37 | 3.922 | 171 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Heft |  |
| Wind Blast | 42.511 | 1,32 | 4.191 | 178 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Wind Serpent's Fury | 41.935 | 1,28 | 4.077 | 171 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Devour | 38.529 | 1,21 | 5.084 | 196 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 317.829 | 1,12 | 6.132 | 1.949 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.488 | 0,66 | 4.825 | 413 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Firestorm | 50.068 | 1,64 | 7.243 | 363 | Considered Casting, Extraction, Concentrated Area, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 0,78 | 4.378 | 194 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  cond. |
| Bone Cage | 42.173 | 1,32 | 5.996 | 253 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Rain of Arrows | 39.149 | 0,80 | 4.695 | 184 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Supercharged Slam | 36.675 | 0,70 | 5.354 | 196 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Comet | 33.277 | 1,48 | 6.228 | 207 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Considered Casting |  |
| Profane Ritual | 27.981 | 1,39 | 9.359 | 262 | Acute Affliction, Considered Casting, Derange, Hourglass, Acrimony |  |
| Thrashing Vines | 26.471 | 1,49 | 6.797 | 180 | Bleed III, Concentrated Area, Pure Brutality, Heft, Considered Casting |  |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 210.443 | 0,74 | 4.240 | 892 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 156.188 | 1,21 | 4.385 | 685 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Oil Barrage | 68.621 | 1,21 | 4.710 | 323 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rain of Arrows | 56.086 | 1,14 | 3.957 | 222 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Supercharged Slam | 47.947 | 0,91 | 4.419 | 212 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Wind Serpent's Fury | 40.152 | 1,23 | 4.108 | 165 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Boneshatter | 39.672 | 1,12 | 4.385 | 174 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 37.586 | 1,15 | 3.975 | 149 | Bleed II, Poison II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Devour | 30.776 | 0,97 | 4.747 | 146 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Poisonburst Arrow | 30.352 | 1,40 | 3.806 | 116 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 229.690 | 0,81 | 4.301 | 988 | Bleed III, Concentrated Area, Inexorable Critical, Deliberation, Considered Casting |  |
| Hammer of the Gods | 108.901 | 0,85 | 5.005 | 545 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  cond. |
| Oil Barrage | 69.402 | 1,23 | 4.824 | 335 | Bleed III, Inexorable Critical, Concentrated Area, Hit and Run, Brutality II |  cond. |
| Rain of Arrows | 63.646 | 1,30 | 4.015 | 256 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |  cond. |
| Supercharged Slam | 48.551 | 0,92 | 4.524 | 220 | Bleed III, Heavy Swing, Concentrated Area, Inexorable Critical, Pure Brutality |  |
| Firestorm | 37.737 | 1,23 | 4.441 | 168 | Fire Penetration II, Considered Casting, Concentrated Area, Inexorable Critical, Hourglass |  |
| Plasma Blast | 37.495 | 1,27 | 5.358 | 201 | Hit and Run, Elemental Penetration, Elemental Armament II, Elemental Focus, Deliberation |  |
| Poisonburst Arrow | 33.346 | 1,53 | 3.861 | 129 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Vaulting Impact | 32.711 | 1,00 | 4.254 | 139 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  |
| Snap | 31.564 | 1,50 | 4.228 | 133 | Inexorable Critical, Considered Casting, Concentrated Area, Elemental Focus, Deliberation |  |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.980 | 1.173 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 135.788 | 1,05 | 4.493 | 610 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Supercharged Slam | 61.098 | 1,16 | 4.517 | 276 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 56.092 | 0,99 | 4.449 | 250 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  cond. |
| Rain of Arrows | 45.008 | 0,92 | 4.151 | 187 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Wind Serpent's Fury | 38.043 | 1,17 | 4.005 | 152 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Boneshatter | 36.499 | 1,03 | 4.493 | 164 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |
| Bone Cage | 35.636 | 1,11 | 3.934 | 140 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 34.990 | 1,09 | 4.005 | 140 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |
| Plasma Blast | 33.942 | 1,15 | 4.588 | 156 | Hit and Run, Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus |  |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 209.293 | 0,74 | 5.893 | 1.233 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 93.856 | 0,73 | 5.185 | 487 | Poison II, Bleed III, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Rain of Arrows | 48.834 | 1,00 | 4.821 | 235 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 47.776 | 1,56 | 6.370 | 304 | Considered Casting, Concentrated Area, Extraction, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 0,78 | 5.235 | 232 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  cond. |
| Supercharged Slam | 36.675 | 0,70 | 5.584 | 205 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Bone Cage | 27.881 | 0,87 | 5.817 | 162 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Boneshatter | 26.180 | 0,74 | 5.165 | 135 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Heavy Swing |  |
| Snap | 25.571 | 1,22 | 4.989 | 128 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Deliberation |  |
| Sunder | 25.177 | 0,90 | 5.650 | 142 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 209.238 | 0,74 | 4.325 | 905 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 102.484 | 0,80 | 5.027 | 515 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Oil Barrage | 67.686 | 1,20 | 4.847 | 328 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Hit and Run |  cond. |
| Rain of Arrows | 53.010 | 1,08 | 4.036 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |
| Supercharged Slam | 46.520 | 0,88 | 4.546 | 211 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Poisonburst Arrow | 32.045 | 1,47 | 3.882 | 124 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Devour | 30.925 | 0,97 | 4.881 | 151 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Vaulting Impact | 30.791 | 0,94 | 4.276 | 132 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Brutality II |  |
| Firestorm | 30.451 | 1,00 | 4.492 | 137 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Plasma Blast | 29.546 | 1,00 | 5.382 | 159 | Hit and Run, Elemental Penetration, Bleed III, Deliberation, Close Combat II |  |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.938 | 1.161 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 139.151 | 1,08 | 4.514 | 628 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Oil Barrage | 62.894 | 1,11 | 4.459 | 280 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  cond. |
| Supercharged Slam | 62.639 | 1,19 | 4.543 | 285 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 49.231 | 1,00 | 4.571 | 225 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Wind Serpent's Fury | 40.020 | 1,23 | 3.964 | 159 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Boneshatter | 37.316 | 1,05 | 4.514 | 168 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |
| Wind Blast | 37.247 | 1,16 | 3.964 | 148 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |
| Devour | 36.937 | 1,16 | 4.543 | 168 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Heft |  |
| Bone Cage | 36.002 | 1,12 | 4.331 | 156 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 237.701 | 0,84 | 4.449 | 1.058 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Hammer of the Gods | 97.557 | 0,76 | 5.056 | 493 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  cond. |
| Oil Barrage | 55.610 | 0,98 | 4.809 | 267 | Hit and Run, Concentrated Area, Pure Brutality, Heft, Close Combat II |  cond. |
| Rain of Arrows | 52.237 | 1,07 | 4.478 | 234 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |
| Firestorm | 44.760 | 1,46 | 4.518 | 202 | Considered Casting, Concentrated Area, Hourglass, Elemental Penetration, Elemental Focus |  |
| Snap | 32.667 | 1,56 | 4.624 | 151 | Considered Casting, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |
| Bone Cage | 31.789 | 0,99 | 4.427 | 141 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Sunder | 30.901 | 1,11 | 5.056 | 156 | Heavy Swing, Concentrated Area, Brutality II, Inexorable Critical, Runic Infusion |  |
| Supercharged Slam | 27.620 | 0,53 | 5.830 | 161 | Bleed III, Heavy Swing, Concentrated Area, Pure Brutality, Heft |  |
| Devour | 25.117 | 0,79 | 4.907 | 123 | Bleed III, Concentrated Area, Pure Brutality, Hit and Run, Heavy Swing |  |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 1,05 | 3.861 | 1.144 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 161.417 | 1,25 | 4.147 | 669 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Oil Barrage | 61.954 | 1,10 | 4.491 | 278 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  cond. |
| Supercharged Slam | 58.172 | 1,11 | 4.330 | 252 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.240 | 0,96 | 4.081 | 193 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 38.033 | 1,07 | 4.663 | 177 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 36.537 | 1,12 | 3.931 | 144 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Devour | 36.216 | 1,14 | 4.262 | 154 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Vaulting Impact | 35.430 | 1,08 | 3.670 | 130 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Blast | 35.271 | 1,10 | 3.670 | 129 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 295.770 | 1,04 | 3.832 | 1.133 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 167.230 | 1,30 | 4.124 | 690 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Supercharged Slam | 64.216 | 1,22 | 4.257 | 273 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 54.579 | 0,96 | 4.503 | 246 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 54.450 | 1,11 | 3.721 | 203 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Devour | 40.257 | 1,27 | 4.192 | 169 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 39.001 | 1,21 | 3.701 | 144 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Serpent's Fury | 37.935 | 1,16 | 3.875 | 147 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Vaulting Impact | 37.848 | 1,16 | 3.701 | 140 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Boneshatter | 37.568 | 1,06 | 4.458 | 167 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 230.921 | 0,81 | 4.439 | 1.025 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Hammer of the Gods | 95.741 | 0,74 | 5.022 | 481 | Bleed III, Inexorable Critical, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Oil Barrage | 51.467 | 0,91 | 4.756 | 245 | Hit and Run, Concentrated Area, Brutality II, Heft, Close Combat II |  cond. |
| Rain of Arrows | 48.026 | 0,98 | 4.429 | 213 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 47.577 | 1,55 | 4.514 | 215 | Considered Casting, Concentrated Area, Hourglass, Elemental Focus, Deliberation |  |
| Snap | 30.718 | 1,46 | 4.619 | 142 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Bone Cage | 30.516 | 0,95 | 4.415 | 135 | Bleed III, Concentrated Area, Inexorable Critical, Pure Brutality, Heft |  |
| Sunder | 27.154 | 0,98 | 5.022 | 136 | Heavy Swing, Concentrated Area, Brutality II, Inexorable Critical, Runic Infusion |  |
| Supercharged Slam | 26.962 | 0,51 | 5.841 | 157 | Bleed III, Heavy Swing, Concentrated Area, Pure Brutality, Heft |  |
| Plasma Blast | 26.606 | 0,90 | 4.797 | 128 | Hit and Run, Bleed III, Deliberation, Close Combat II, Elemental Armament II |  |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 0,78 | 4.154 | 923 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 118.739 | 0,92 | 4.807 | 571 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Supercharged Slam | 49.451 | 0,94 | 4.691 | 232 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 45.959 | 0,81 | 4.781 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 44.800 | 0,91 | 4.190 | 188 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 37.009 | 1,21 | 4.111 | 152 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 29.518 | 0,92 | 4.169 | 123 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Wind Blast | 29.196 | 0,91 | 4.282 | 125 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Devour | 28.446 | 0,90 | 4.691 | 133 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |
| Flicker Strike | 27.641 | 0,99 | 4.131 | 114 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  cond. |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 298.896 | 1,05 | 3.730 | 1.115 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 168.742 | 1,31 | 4.013 | 677 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Supercharged Slam | 64.772 | 1,23 | 4.142 | 268 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 57.064 | 1,01 | 4.382 | 250 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 56.851 | 1,16 | 3.625 | 206 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Devour | 40.618 | 1,28 | 4.079 | 166 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 39.353 | 1,22 | 3.604 | 142 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Serpent's Fury | 38.267 | 1,17 | 3.774 | 144 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Vaulting Impact | 38.178 | 1,17 | 3.604 | 138 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Boneshatter | 37.726 | 1,06 | 4.337 | 164 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 205.438 | 0,72 | 5.457 | 1.121 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.524 | 0,66 | 4.967 | 425 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Oil Barrage | 44.813 | 0,79 | 5.410 | 242 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 31.452 | 1,03 | 5.887 | 185 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 30.253 | 0,94 | 5.153 | 156 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 29.227 | 1,30 | 5.112 | 149 | Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement, Considered Casting |  |
| Ember Fusillade | 26.118 | 1,27 | 5.558 | 145 | Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation, Extraction |  |
| Boneshatter | 25.778 | 0,72 | 4.967 | 128 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.858 | 1.137 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 125.550 | 0,97 | 4.445 | 558 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Supercharged Slam | 56.481 | 1,07 | 4.468 | 252 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 55.977 | 0,99 | 4.311 | 241 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 47.490 | 0,97 | 3.812 | 181 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 37.980 | 1,07 | 4.225 | 160 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 36.204 | 1,11 | 3.903 | 141 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Bone Cage | 35.636 | 1,11 | 3.812 | 136 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 35.026 | 1,09 | 3.858 | 135 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Vaulting Impact | 32.683 | 1,00 | 3.858 | 126 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 329.128 | 1,16 | 4.728 | 1.556 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 191.147 | 1,48 | 5.496 | 1.051 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Supercharged Slam | 75.971 | 1,44 | 5.364 | 407 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 71.006 | 1,26 | 5.498 | 390 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 58.553 | 1,19 | 4.814 | 282 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 49.356 | 1,61 | 4.672 | 231 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Inexorable Critical |  |
| Wind Blast | 45.129 | 1,40 | 4.895 | 221 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  |
| Flicker Strike | 44.643 | 1,59 | 4.697 | 210 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  cond. |
| Bone Cage | 44.543 | 1,39 | 4.745 | 211 | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heft |  |
| Devour | 42.701 | 1,35 | 5.364 | 229 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 0,78 | 4.163 | 926 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 115.470 | 0,90 | 4.787 | 553 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Supercharged Slam | 48.139 | 0,92 | 4.679 | 225 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 45.959 | 0,81 | 4.787 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 44.781 | 0,91 | 4.218 | 189 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 36.102 | 1,18 | 4.120 | 149 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 29.518 | 0,92 | 4.179 | 123 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Wind Blast | 28.410 | 0,88 | 4.284 | 122 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Devour | 27.676 | 0,87 | 4.679 | 129 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |
| Flicker Strike | 26.868 | 0,96 | 4.143 | 111 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  cond. |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 310.278 | 1,09 | 4.318 | 1.340 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 132.158 | 1,03 | 4.888 | 646 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Supercharged Slam | 59.453 | 1,13 | 4.904 | 292 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 58.923 | 1,04 | 4.748 | 280 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 49.989 | 1,02 | 4.268 | 213 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 39.979 | 1,12 | 4.524 | 181 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 38.110 | 1,17 | 4.356 | 166 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Bone Cage | 37.512 | 1,17 | 4.275 | 160 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 36.870 | 1,15 | 4.312 | 159 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Vaulting Impact | 34.404 | 1,05 | 4.312 | 148 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |

