# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **4198 de 5031** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 6532. Habilidades sin daño propio (auras, buffs, etc.): 188.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). cond. = habilidad limitada por gloria, una condición de uso o el consumo de cargas: PoB puede contar su DPS como si se usara sin parar (Hammer of the Gods necesita Gloria llena por cada golpe, así que su DPS real es mucho menor). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS (sin habilidades de cadáver)

Detonate Dead sale primera en todas las ascensiones (~200.000–340.000 DPS) porque PoB supone que siempre hay un cadáver de monstruo normal que detonar; contra un jefe solo eso no se cumple. Va aparte, abajo.

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Acolyte of Chayula | Thunderous Impact | 239.225 | 4.835 | 1985 | 102 | Permafrost Staff | Close Combat II, Lightning Mastery, Poison II, Elemental Penetration, Lightning Attunement |  |
| Assassin | Hammer of the Gods | 201.033 | 4.371 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Titan | Hammer of the Gods | 191.147 | 5.496 | 2422 | 0 | Ruination Maul | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Invoker | Thunderous Impact | 181.118 | 4.864 | 1985 | 130 | Permafrost Staff | Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Titan | Anchor Drop | 179.923 | 5.576 | 2461 | 0 | Ruination Maul | Bleed III, Brutality II, Cooldown Recovery II, Deliberation, Close Combat II |  |
| Amazon | Thunderous Impact | 176.186 | 4.322 | 1964 | 0 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Assassin | Thunderous Impact | 171.466 | 4.835 | 1985 | 102 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Close Combat II, Lightning Mastery, Elemental Armament II |  |
| Titan | Arohongui's Bloodmoon | 171.125 | 5.005 | 2058 | 0 | Permafrost Staff | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Heavy Projectiles II |  |
| Amazon | Hammer of the Gods | 170.416 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Assassin | Arohongui's Bloodmoon | 169.663 | 4.018 | 1691 | 242 | Permafrost Staff | Inexorable Critical, Elemental Focus, Cold Attunement, Deliberation, Considered Casting |  |
| Spirit Walker | Hammer of the Gods | 168.742 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Spirit Walker | Thunderous Impact | 168.205 | 4.322 | 1964 | 0 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Ritualist | Hammer of the Gods | 167.230 | 4.124 | 1944 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Gemling Legionnaire | Thunderous Impact | 165.777 | 5.119 | 2230 | 0 | Permafrost Staff | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Ritualist | Thunderous Impact | 163.785 | 4.439 | 2019 | 0 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Pathfinder | Hammer of the Gods | 161.417 | 4.147 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Master at Arms | Thunderous Impact | 159.810 | 5.162 | 2213 | 0 | Permafrost Staff | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Pathfinder | Thunderous Impact | 156.491 | 4.671 | 2006 | 0 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Infiltrator | Hammer of the Gods | 156.188 | 4.385 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Deadeye | Hammer of the Gods | 155.022 | 3.981 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Deadeye | Thunderous Impact | 153.213 | 4.390 | 2006 | 0 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Acolyte of Chayula | Hammer of the Gods | 152.710 | 4.922 | 1985 | 186 | Ruination Maul | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  cond. |
| Witchhunter | Thunderous Impact | 152.619 | 5.079 | 2003 | 0 | Permafrost Staff | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Knight | Thunderous Impact | 152.520 | 4.760 | 2003 | 0 | Permafrost Staff | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Oracle | Arohongui's Bloodmoon | 150.545 | 4.623 | 1634 | 480 | Permafrost Staff | Elemental Focus, Inexorable Critical, Cold Attunement, Deliberation, Considered Casting |  |
| Martial Artist | Thunderous Impact | 148.876 | 4.887 | 1995 | 130 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Tactician | Thunderous Impact | 144.988 | 4.613 | 2003 | 0 | Permafrost Staff | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Lich | Thunderous Impact | 142.506 | 5.732 | 2128 | 674 | Permafrost Staff | Close Combat II, Lightning Mastery, Lightning Attunement, Elemental Penetration, Elemental Armament II |  |
| Gemling Legionnaire | Hammer of the Gods | 142.499 | 5.002 | 2230 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Infiltrator | Thunderous Impact | 142.052 | 4.850 | 1985 | 102 | Permafrost Staff | Elemental Penetration, Lightning Attunement, Close Combat II, Elemental Armament II, Elemental Focus |  |
| Acolyte of Chayula | Arohongui's Bloodmoon | 141.683 | 4.118 | 1718 | 242 | Permafrost Staff | Inexorable Critical, Deliberation, Extraction, Heavy Projectiles II, Considered Casting |  |
| Shaman | Arohongui's Bloodmoon | 140.119 | 4.603 | 1634 | 503 | Permafrost Staff | Elemental Focus, Deliberation, Inexorable Critical, Cold Attunement, Considered Casting |  |
| Master at Arms | Hammer of the Gods | 139.151 | 4.514 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Infiltrator | Arohongui's Bloodmoon | 138.369 | 4.033 | 1691 | 242 | Permafrost Staff | Inexorable Critical, Elemental Focus, Cold Attunement, Deliberation, Considered Casting |  |
| Knight | Hammer of the Gods | 135.788 | 4.493 | 1961 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Witchhunter | Hammer of the Gods | 132.158 | 4.888 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Acolyte of Chayula | Anchor Drop | 130.636 | 4.343 | 1964 | 102 | Ruination Maul | Poison II, Bleed II, Deliberation, Brutality II, Close Combat II |  |
| Stormweaver | Arohongui's Bloodmoon | 130.206 | 6.227 | 1606 | 1549 | Permafrost Staff | Elemental Focus, Cold Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Gemling Legionnaire | Anchor Drop | 127.771 | 5.002 | 2230 | 0 | Ruination Maul | Bleed II, Brutality II, Heft, Deliberation, Close Combat II |  |
| Witchhunter | Anchor Drop | 127.695 | 4.445 | 2003 | 0 | Ruination Maul | Bleed II, Brutality II, Deliberation, Close Combat II, Heft |  |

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
| Acolyte of Chayula | Thunderous Impact | 1.157 | 239.225 | 4.835 |  |
| Titan | Hammer of the Gods | 1.051 | 191.147 | 5.496 |  cond. |
| Titan | Anchor Drop | 1.003 | 179.923 | 5.576 |  |
| Disciple of Varashta | Arohongui's Bloodmoon | 981 | 122.972 | 7.979 |  |
| Invoker | Thunderous Impact | 881 | 181.118 | 4.864 |  |
| Assassin | Hammer of the Gods | 879 | 201.033 | 4.371 |  cond. |
| Titan | Arohongui's Bloodmoon | 857 | 171.125 | 5.005 |  |
| Gemling Legionnaire | Thunderous Impact | 849 | 165.777 | 5.119 |  |
| Assassin | Thunderous Impact | 829 | 171.466 | 4.835 |  |
| Master at Arms | Thunderous Impact | 825 | 159.810 | 5.162 |  |
| Lich | Thunderous Impact | 817 | 142.506 | 5.732 |  |
| Stormweaver | Arohongui's Bloodmoon | 811 | 130.206 | 6.227 |  |
| Chronomancer | Arohongui's Bloodmoon | 790 | 126.918 | 6.227 |  |
| Witchhunter | Thunderous Impact | 775 | 152.619 | 5.079 |  |
| Amazon | Thunderous Impact | 761 | 176.186 | 4.322 |  |
| Acolyte of Chayula | Hammer of the Gods | 752 | 152.710 | 4.922 |  cond. |
| Pathfinder | Thunderous Impact | 731 | 156.491 | 4.671 |  |
| Martial Artist | Thunderous Impact | 728 | 148.876 | 4.887 |  |
| Ritualist | Thunderous Impact | 727 | 163.785 | 4.439 |  |
| Spirit Walker | Thunderous Impact | 727 | 168.205 | 4.322 |  |
| Knight | Thunderous Impact | 726 | 152.520 | 4.760 |  |
| Titan | Thunderous Impact | 716 | 126.473 | 5.660 |  |
| Gemling Legionnaire | Hammer of the Gods | 713 | 142.499 | 5.002 |  cond. |
| Disciple of Varashta | Thunderous Impact | 707 | 115.417 | 6.125 |  |
| Oracle | Arohongui's Bloodmoon | 696 | 150.545 | 4.623 |  |
| Ritualist | Hammer of the Gods | 690 | 167.230 | 4.124 |  cond. |
| Infiltrator | Thunderous Impact | 689 | 142.052 | 4.850 |  |
| Infiltrator | Hammer of the Gods | 685 | 156.188 | 4.385 |  cond. |
| Amazon | Hammer of the Gods | 684 | 170.416 | 4.013 |  cond. |
| Assassin | Arohongui's Bloodmoon | 682 | 169.663 | 4.018 |  |
| Spirit Walker | Hammer of the Gods | 677 | 168.742 | 4.013 |  cond. |
| Deadeye | Thunderous Impact | 673 | 153.213 | 4.390 |  |
| Pathfinder | Hammer of the Gods | 669 | 161.417 | 4.147 |  cond. |
| Tactician | Thunderous Impact | 669 | 144.988 | 4.613 |  |
| Chronomancer | Thunderous Impact | 648 | 117.926 | 5.499 |  |
| Infernalist | Thunderous Impact | 648 | 122.592 | 5.284 |  |
| Witchhunter | Hammer of the Gods | 646 | 132.158 | 4.888 |  cond. |
| Shaman | Arohongui's Bloodmoon | 645 | 140.119 | 4.603 |  |
| Gemling Legionnaire | Anchor Drop | 639 | 127.771 | 5.002 |  |
| Stormweaver | Thunderous Impact | 635 | 115.417 | 5.499 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DPS sin cadáveres | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|---|---|
| Gemling Legionnaire | 251 | 341.067 | Detonate Dead | 165.777 | Thunderous Impact | 1.362 | Detonate Dead |
| Titan | 250 | 329.128 | Detonate Dead | 191.147 | Hammer of the Gods | 1.556 | Detonate Dead |
| Acolyte of Chayula | 255 | 326.636 | Detonate Dead | 239.225 | Thunderous Impact | 1.380 | Detonate Dead |
| Infernalist | 251 | 317.829 | Detonate Dead | 122.592 | Thunderous Impact | 1.949 | Detonate Dead |
| Witchhunter | 251 | 310.278 | Detonate Dead | 152.619 | Thunderous Impact | 1.340 | Detonate Dead |
| Spirit Walker | 253 | 298.896 | Detonate Dead | 168.742 | Hammer of the Gods | 1.115 | Detonate Dead |
| Pathfinder | 254 | 296.257 | Detonate Dead | 161.417 | Hammer of the Gods | 1.144 | Detonate Dead |
| Amazon | 251 | 296.257 | Detonate Dead | 176.186 | Thunderous Impact | 1.105 | Detonate Dead |
| Ritualist | 252 | 295.770 | Detonate Dead | 167.230 | Hammer of the Gods | 1.133 | Detonate Dead |
| Tactician | 251 | 294.764 | Detonate Dead | 144.988 | Thunderous Impact | 1.137 | Detonate Dead |
| Master at Arms | 254 | 294.764 | Detonate Dead | 159.810 | Thunderous Impact | 1.161 | Detonate Dead |
| Knight | 250 | 294.764 | Detonate Dead | 152.520 | Thunderous Impact | 1.173 | Detonate Dead |
| Deadeye | 251 | 292.039 | Detonate Dead | 155.022 | Hammer of the Gods | 1.078 | Detonate Dead |
| Blood Mage | 251 | 274.692 | Detonate Dead | 120.690 | Thunderous Impact | — (EHP no fiable) |  |
| Assassin | 247 | 258.017 | Detonate Dead | 201.033 | Hammer of the Gods | 1.090 | Detonate Dead |
| Oracle | 250 | 237.701 | Detonate Dead | 150.545 | Arohongui's Bloodmoon | 1.058 | Detonate Dead |
| Shaman | 249 | 230.921 | Detonate Dead | 140.119 | Arohongui's Bloodmoon | 1.025 | Detonate Dead |
| Invoker | 253 | 229.690 | Detonate Dead | 181.118 | Thunderous Impact | 988 | Detonate Dead |
| Warbringer | 252 | 222.312 | Detonate Dead | 116.495 | Arohongui's Bloodmoon | 926 | Detonate Dead |
| Smith of Kitava | 253 | 222.312 | Detonate Dead | 118.739 | Hammer of the Gods | 923 | Detonate Dead |
| Infiltrator | 249 | 210.443 | Detonate Dead | 156.188 | Hammer of the Gods | 892 | Detonate Dead |
| Lich | 249 | 209.293 | Detonate Dead | 142.506 | Thunderous Impact | 1.233 | Detonate Dead |
| Martial Artist | 253 | 209.238 | Detonate Dead | 148.876 | Thunderous Impact | 905 | Detonate Dead |
| Stormweaver | 249 | 205.438 | Detonate Dead | 130.206 | Arohongui's Bloodmoon | 1.121 | Detonate Dead |
| Chronomancer | 252 | 191.067 | Detonate Dead | 126.918 | Arohongui's Bloodmoon | 1.043 | Detonate Dead |
| Disciple of Varashta | 251 | 186.065 | Detonate Dead | 122.972 | Arohongui's Bloodmoon | 1.337 | Detonate Dead |

## Dónde rinde más cada habilidad (ventaja de la ascensión)

Con equipo blanco y árbol greedy, el DPS bruto depende sobre todo de la habilidad, así que las mismas habilidades encabezan todas las ascensiones. La **ventaja** compara el DPS de una habilidad en una ascensión con su mediana en todas: 2,0 = el doble que la ascensión típica. Es la mejor pista de combinaciones que la ascensión potencia de verdad (incluidas las que nadie juega). Solo habilidades con DPS ≥ 10.000.

| Ascensión | Habilidad | Ventaja | DPS | EHP | Soportes |
|---|---|---|---|---|---|
| Ritualist | Explosive Grenade | 2,93 | 21.457 | 4.672 | Bleed III, Concentrated Area, Fire Attunement, Elemental Armament II, Deliberation |
| Acolyte of Chayula | Herald of Blood | 2,91 | 17.240 | 4.321 | Poison II, Deadly Herald, Close Combat II, Brutality II, Bleed II |
| Acolyte of Chayula | Poisonburst Arrow | 2,83 | 61.477 | 3.792 | Poison II, Inexorable Critical, Hit and Run, Deliberation, Close Combat II |
| Acolyte of Chayula | Bonespear Field | 2,81 | 14.494 | 3.874 | Poison II, Inexorable Critical, Hit and Run, Close Combat II, Delayed Reaction |
| Acolyte of Chayula | Gas Arrow | 2,70 | 21.107 | 3.792 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Deliberation |
| Acolyte of Chayula | Tempest Flurry | 2,67 | 24.643 | 3.917 | Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II, Elemental Penetration |
| Acolyte of Chayula | Freezing Salvo | 2,66 | 21.316 | 4.412 | Hit and Run, Concentrated Area, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Magnetic Salvo | 2,62 | 11.530 | 4.092 | Poison II, Hit and Run, Ballistics, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Glacial Cascade | 2,53 | 13.481 | 4.224 | Hit and Run, Inexorable Critical, Concentrated Area, Deliberation, Close Combat II |
| Lich | Wardbound Minions | 2,47 | 13.527 | 7.208 | Elemental Penetration, Feeding Frenzy II, Concentrated Area, Deliberation, Cold Attunement |
| Acolyte of Chayula | Cyclone | 2,45 | 13.591 | 5.100 | Hit and Run, Deliberation, Close Combat II, Inexorable Critical, Chaos Attunement |
| Acolyte of Chayula | Lightning Rod | 2,42 | 15.294 | 4.412 | Hit and Run, Concentrated Area, Deliberation, Close Combat II, Heavy Projectiles II |
| Assassin | Herald of Blood | 2,39 | 14.144 | 4.278 | Poison II, Deadly Herald, Brutality II, Bleed II, Close Combat II |
| Acolyte of Chayula | Toxic Growth | 2,33 | 12.330 | 3.960 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Close Combat II |
| Acolyte of Chayula | Storm Wave | 2,33 | 32.362 | 4.092 | Hit and Run, Concentrated Area, Inexorable Critical, Deliberation, Close Combat II |
| Acolyte of Chayula | Spiral Volley | 2,30 | 30.737 | 3.792 | Poison II, Inexorable Critical, Hit and Run, Close Combat II, Ballistics |
| Acolyte of Chayula | Vine Arrow | 2,28 | 38.796 | 4.092 | Poison II, Inexorable Critical, Hit and Run, Ballistics, Deliberation |
| Acolyte of Chayula | Ice Shot | 2,28 | 34.897 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Inexorable Critical |
| Acolyte of Chayula | Shard of Winter | 2,28 | 41.297 | 4.295 | Embitter, Elemental Focus, Controlled Destruction, Deliberation, Extraction |
| Acolyte of Chayula | Shadow Assault | 2,25 | 17.257 | 3.792 | Poison II, Inexorable Critical, Runic Infusion, Close Combat II, Brutality II |
| Acolyte of Chayula | Blade of Night | 2,22 | 19.639 | 4.181 | Poison II, Inexorable Critical, Runic Infusion, Close Combat II, Hit and Run |
| Acolyte of Chayula | Falling Thunder | 2,22 | 32.553 | 3.834 | Hit and Run, Inexorable Critical, Concentrated Area, Close Combat II, Poison II |
| Acolyte of Chayula | Shockchain Arrow | 2,17 | 18.555 | 4.412 | Hit and Run, Deliberation, Poison II, Close Combat II, Inexorable Critical |
| Acolyte of Chayula | Ice Strike | 2,17 | 34.828 | 4.455 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Overextend |
| Acolyte of Chayula | Escape Shot | 2,16 | 13.474 | 4.007 | Concentrated Area, Inexorable Critical, Close Combat II, Ballistics, Chaos Attunement |
| Acolyte of Chayula | Engulf in Darkness | 2,16 | 11.923 | 4.363 | Poison II, Close Combat II, Brutality II, Bleed II, Rapid Attacks II |
| Acolyte of Chayula | Lightning Arrow | 2,15 | 27.564 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Chaos Attunement |
| Acolyte of Chayula | Blood Hunt | 2,13 | 26.209 | 3.960 | Poison II, Concentrated Area, Hit and Run, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Tear Through Reality | 2,12 | 24.692 | 4.630 | Poison II, Cooldown Recovery II, Close Combat II, Inexorable Critical, Chaos Attunement |
| Assassin | Bonespear Field | 2,11 | 10.907 | 3.792 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Bleed II |
| Assassin | Nightmare | 2,11 | 10.586 | 3.792 | Bleed II, Poison II, Inexorable Critical, Brutality II, Heft |
| Acolyte of Chayula | Nightmare | 2,11 | 10.574 | 3.840 | Poison II, Bleed II, Inexorable Critical, Overextend, Runic Infusion |
| Acolyte of Chayula | Electrocuting Arrow | 2,10 | 34.338 | 4.412 | Hit and Run, Deliberation, Close Combat II, Heavy Projectiles II, Inexorable Critical |
| Acolyte of Chayula | Cobra Lash | 2,10 | 24.232 | 3.877 | Poison II, Inexorable Critical, Deliberation, Runic Infusion, Brutality II |
| Acolyte of Chayula | Rain of Arrows | 2,09 | 102.328 | 3.943 | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |
| Acolyte of Chayula | Rapid Shot | 2,09 | 36.808 | 5.410 | Hit and Run, Fire Penetration II, Deliberation, Close Combat II, Heavy Projectiles II |
| Acolyte of Chayula | Molten Blast | 2,08 | 25.448 | 4.818 | Hit and Run, Concentrated Area, Inexorable Critical, Close Combat II, Fire Penetration II |
| Ritualist | Detonating Arrow | 2,06 | 18.972 | 3.956 | Bleed III, Hit and Run, Ballistics, Close Combat II, Fire Penetration II |
| Acolyte of Chayula | Perfect Squall | 2,05 | 33.888 | 4.405 | Poison II, Inexorable Critical, Hit and Run, Close Combat II, Heavy Projectiles II |
| Lich | Skeletal Brute | 2,04 | 14.446 | 7.125 | Bleed III, Feeding Frenzy II, Brutality II, Poison II, Heavy Swing |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 326.636 | 1,15 | 4.225 | 1.380 | Concentrated Area, Inexorable Critical, Bleed III, Deliberation, Brutality II |  |
| Thunderous Impact | 239.225 | 1,63 | 4.835 | 1.157 | Close Combat II, Lightning Mastery, Poison II, Elemental Penetration, Lightning Attunement |  |
| Hammer of the Gods | 152.710 | 1,19 | 4.922 | 752 | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  cond. |
| Arohongui's Bloodmoon | 141.683 | 1,60 | 4.118 | 583 | Inexorable Critical, Deliberation, Extraction, Heavy Projectiles II, Considered Casting |  |
| Anchor Drop | 130.636 | 1,21 | 4.343 | 567 | Poison II, Bleed II, Deliberation, Brutality II, Close Combat II |  |
| Rain of Arrows | 102.328 | 2,09 | 3.943 | 403 | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |  cond. |
| Oil Barrage | 92.428 | 1,63 | 4.740 | 438 | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Brutality II |  cond. |
| Skyfall | 80.076 | 1,73 | 5.046 | 404 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Cold Mastery |  cond. |
| Poisonburst Arrow | 61.477 | 2,83 | 3.792 | 233 | Poison II, Inexorable Critical, Hit and Run, Deliberation, Close Combat II |  |
| Supercharged Slam | 55.730 | 1,06 | 4.504 | 251 | Bleed III, Concentrated Area, Inexorable Critical, Heavy Swing, Brutality II |  |

### Amazon

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 1,05 | 3.730 | 1.105 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Thunderous Impact | 176.186 | 1,20 | 4.322 | 761 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 170.416 | 1,32 | 4.013 | 684 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Anchor Drop | 119.360 | 1,10 | 4.187 | 500 | Bleed II, Poison II, Brutality II, Deliberation, Close Combat II |  |
| Arohongui's Bloodmoon | 70.556 | 0,80 | 3.647 | 257 | Inexorable Critical, Elemental Focus, Elemental Penetration, Deliberation, Cold Attunement |  |
| Supercharged Slam | 64.555 | 1,23 | 4.187 | 270 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 62.156 | 1,27 | 3.625 | 225 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Oil Barrage | 57.308 | 1,01 | 4.382 | 251 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Crushing Earth | 44.911 | 1,39 | 3.647 | 164 | Poison II, Bleed II, Inexorable Critical, Brutality II, Considered Casting |  |
| Devour | 41.911 | 1,32 | 4.079 | 171 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |

### Assassin

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 258.017 | 0,91 | 4.225 | 1.090 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 201.033 | 1,56 | 4.371 | 879 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Thunderous Impact | 171.466 | 1,17 | 4.835 | 829 | Elemental Penetration, Lightning Attunement, Close Combat II, Lightning Mastery, Elemental Armament II |  |
| Arohongui's Bloodmoon | 169.663 | 1,92 | 4.018 | 682 | Inexorable Critical, Elemental Focus, Cold Attunement, Deliberation, Considered Casting |  |
| Anchor Drop | 126.919 | 1,17 | 4.300 | 546 | Bleed II, Pure Brutality, Deliberation, Close Combat II, Heft |  |
| Oil Barrage | 85.048 | 1,50 | 4.696 | 399 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rain of Arrows | 68.215 | 1,39 | 3.943 | 269 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Supercharged Slam | 58.403 | 1,11 | 4.405 | 257 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Skyfall | 52.672 | 1,14 | 5.046 | 266 | Extraction, Inexorable Critical, Considered Casting, Concentrated Area, Chaos Attunement |  cond. |
| Wind Serpent's Fury | 51.283 | 1,57 | 4.093 | 210 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |

### Blood Mage

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 274.692 | 0,97 | 208054 | 57.151 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  EHP? |
| Thunderous Impact | 120.690 | 0,82 | 208054 | 25.110 | Lightning Attunement, Elemental Penetration, Close Combat II, Lightning Mastery, Elemental Armament II |  EHP? |
| Hammer of the Gods | 87.613 | 0,68 | 208054 | 18.228 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  EHP? cond. |
| Arohongui's Bloodmoon | 82.503 | 0,93 | 208054 | 17.165 | Extraction, Inexorable Critical, Elemental Penetration, Deliberation, Cold Attunement |  EHP? |
| Anchor Drop | 64.610 | 0,60 | 208054 | 13.442 | Poison II, Bleed II, Brutality II, Heft, Cooldown Recovery II |  EHP? |
| Skyfall | 52.650 | 1,14 | 208054 | 10.954 | Extraction, Considered Casting, Inexorable Critical, Concentrated Area, Chaos Attunement |  EHP? cond. |
| Firestorm | 46.442 | 1,52 | 208054 | 9.663 | Considered Casting, Extraction, Concentrated Area, Inexorable Critical, Hourglass |  EHP? |
| Oil Barrage | 45.438 | 0,80 | 208054 | 9.454 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  EHP? cond. |
| Rain of Arrows | 39.646 | 0,81 | 208054 | 8.248 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  EHP? cond. |
| Supercharged Slam | 37.459 | 0,71 | 208054 | 7.794 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  EHP? |

### Chronomancer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 191.067 | 0,67 | 5.457 | 1.043 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Arohongui's Bloodmoon | 126.918 | 1,44 | 6.227 | 790 | Elemental Focus, Cold Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Thunderous Impact | 117.926 | 0,80 | 5.499 | 648 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 87.042 | 0,68 | 4.967 | 432 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Anchor Drop | 69.162 | 0,64 | 4.861 | 336 | Bleed II, Poison II, Brutality II, Heft, Cooldown Recovery II |  |
| Skyfall | 50.506 | 1,09 | 6.047 | 305 | Extraction, Considered Casting, Inexorable Critical, Concentrated Area, Cold Attunement |  cond. |
| Oil Barrage | 45.938 | 0,81 | 5.410 | 249 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 30.776 | 1,01 | 5.887 | 181 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |

### Deadeye

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 292.039 | 1,03 | 3.690 | 1.078 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 155.022 | 1,20 | 3.981 | 617 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Thunderous Impact | 153.213 | 1,04 | 4.390 | 673 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Anchor Drop | 88.750 | 0,82 | 4.199 | 373 | Bleed II, Poison II, Brutality II, Heft, Deliberation |  |
| Arohongui's Bloodmoon | 64.490 | 0,73 | 3.566 | 230 | Inexorable Critical, Elemental Focus, Elemental Penetration, Deliberation, Cold Attunement |  |
| Oil Barrage | 61.849 | 1,09 | 4.256 | 263 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  cond. |
| Supercharged Slam | 58.172 | 1,11 | 4.156 | 242 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.970 | 0,98 | 3.836 | 184 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Crushing Earth | 44.037 | 1,36 | 3.566 | 157 | Poison II, Bleed II, Inexorable Critical, Brutality II, Considered Casting |  |
| Boneshatter | 37.105 | 1,04 | 4.419 | 164 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |

### Disciple of Varashta

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 186.065 | 0,66 | 7.184 | 1.337 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Arohongui's Bloodmoon | 122.972 | 1,39 | 7.979 | 981 | Elemental Focus, Cold Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Thunderous Impact | 115.417 | 0,79 | 6.125 | 707 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 85.524 | 0,66 | 6.038 | 516 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Anchor Drop | 65.200 | 0,60 | 5.932 | 387 | Bleed II, Poison II, Brutality II, Heft, Cooldown Recovery II |  |
| Skyfall | 50.506 | 1,09 | 7.354 | 371 | Extraction, Considered Casting, Inexorable Critical, Concentrated Area, Cold Attunement |  cond. |
| Oil Barrage | 44.813 | 0,79 | 6.139 | 275 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 6.013 | 235 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 6.009 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 30.750 | 1,00 | 7.448 | 229 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |

### Gemling Legionnaire

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 341.067 | 1,20 | 3.994 | 1.362 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Thunderous Impact | 165.777 | 1,13 | 5.119 | 849 | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Hammer of the Gods | 142.499 | 1,11 | 5.002 | 713 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Anchor Drop | 127.771 | 1,18 | 5.002 | 639 | Bleed II, Brutality II, Heft, Deliberation, Close Combat II |  |
| Arohongui's Bloodmoon | 71.339 | 0,81 | 3.797 | 271 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Elemental Penetration |  |
| Supercharged Slam | 65.821 | 1,25 | 5.047 | 332 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 65.210 | 1,15 | 4.741 | 309 | Bleed III, Concentrated Area, Brutality II, Heft, Hit and Run |  cond. |
| Rain of Arrows | 64.917 | 1,32 | 4.151 | 269 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 46.419 | 1,31 | 4.752 | 221 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Bone Cage | 43.717 | 1,37 | 3.922 | 171 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Heft |  |

### Infernalist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 317.829 | 1,12 | 6.132 | 1.949 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Thunderous Impact | 122.592 | 0,83 | 5.284 | 648 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 85.488 | 0,66 | 4.825 | 413 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  cond. |
| Arohongui's Bloodmoon | 78.792 | 0,89 | 5.039 | 397 | Extraction, Inexorable Critical, Elemental Penetration, Deliberation, Elemental Focus |  |
| Skyfall | 66.430 | 1,43 | 7.702 | 512 | Extraction, Considered Casting, Inexorable Critical, Concentrated Area, Chaos Attunement |  cond. |
| Anchor Drop | 64.672 | 0,60 | 4.673 | 302 | Poison II, Bleed II, Brutality II, Heft, Cooldown Recovery II |  |
| Firestorm | 50.068 | 1,64 | 7.243 | 363 | Considered Casting, Extraction, Concentrated Area, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 0,78 | 4.378 | 194 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  cond. |
| Bone Cage | 42.173 | 1,32 | 5.996 | 253 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Rain of Arrows | 39.149 | 0,80 | 4.695 | 184 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |

### Infiltrator

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 210.443 | 0,74 | 4.240 | 892 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 156.188 | 1,21 | 4.385 | 685 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Thunderous Impact | 142.052 | 0,97 | 4.850 | 689 | Elemental Penetration, Lightning Attunement, Close Combat II, Elemental Armament II, Elemental Focus |  |
| Arohongui's Bloodmoon | 138.369 | 1,57 | 4.033 | 558 | Inexorable Critical, Elemental Focus, Cold Attunement, Deliberation, Considered Casting |  |
| Anchor Drop | 121.304 | 1,12 | 4.315 | 523 | Bleed II, Pure Brutality, Deliberation, Close Combat II, Heft |  |
| Oil Barrage | 68.621 | 1,21 | 4.710 | 323 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Rain of Arrows | 56.086 | 1,14 | 3.957 | 222 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  cond. |
| Supercharged Slam | 47.947 | 0,91 | 4.419 | 212 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Skyfall | 42.904 | 0,93 | 5.061 | 217 | Extraction, Inexorable Critical, Considered Casting, Concentrated Area, Chaos Attunement |  cond. |
| Wind Serpent's Fury | 40.152 | 1,23 | 4.108 | 165 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |

### Invoker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 229.690 | 0,81 | 4.301 | 988 | Bleed III, Concentrated Area, Inexorable Critical, Deliberation, Considered Casting |  |
| Thunderous Impact | 181.118 | 1,23 | 4.864 | 881 | Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Arohongui's Bloodmoon | 115.430 | 1,31 | 4.118 | 475 | Inexorable Critical, Elemental Focus, Deliberation, Extraction, Heavy Projectiles II |  |
| Hammer of the Gods | 108.901 | 0,85 | 5.005 | 545 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  cond. |
| Anchor Drop | 107.078 | 0,99 | 4.418 | 473 | Bleed II, Poison II, Brutality II, Heft, Deliberation |  |
| Oil Barrage | 69.402 | 1,23 | 4.824 | 335 | Bleed III, Inexorable Critical, Concentrated Area, Hit and Run, Brutality II |  cond. |
| Rain of Arrows | 63.646 | 1,30 | 4.015 | 256 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |  cond. |
| Skyfall | 54.702 | 1,18 | 5.046 | 276 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Cold Mastery |  cond. |
| Supercharged Slam | 48.551 | 0,92 | 4.524 | 220 | Bleed III, Heavy Swing, Concentrated Area, Inexorable Critical, Pure Brutality |  |
| Firestorm | 37.737 | 1,23 | 4.441 | 168 | Fire Penetration II, Considered Casting, Concentrated Area, Inexorable Critical, Hourglass |  |

### Knight

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.980 | 1.173 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Thunderous Impact | 152.520 | 1,04 | 4.760 | 726 | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Hammer of the Gods | 135.788 | 1,05 | 4.493 | 610 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Anchor Drop | 104.280 | 0,96 | 4.586 | 478 | Bleed III, Brutality II, Deliberation, Close Combat II, Heft |  |
| Supercharged Slam | 61.098 | 1,16 | 4.517 | 276 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Arohongui's Bloodmoon | 56.999 | 0,65 | 3.822 | 218 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Elemental Penetration |  |
| Oil Barrage | 56.092 | 0,99 | 4.449 | 250 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  cond. |
| Rain of Arrows | 45.008 | 0,92 | 4.151 | 187 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Rend | 39.215 | 1,15 | 4.517 | 177 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Wind Serpent's Fury | 38.043 | 1,17 | 4.005 | 152 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |

### Lich

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 209.293 | 0,74 | 5.893 | 1.233 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Thunderous Impact | 142.506 | 0,97 | 5.732 | 817 | Close Combat II, Lightning Mastery, Lightning Attunement, Elemental Penetration, Elemental Armament II |  |
| Hammer of the Gods | 93.856 | 0,73 | 5.185 | 487 | Poison II, Bleed III, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Arohongui's Bloodmoon | 92.600 | 1,05 | 4.898 | 454 | Inexorable Critical, Extraction, Deliberation, Elemental Penetration, Heavy Projectiles II |  |
| Anchor Drop | 69.729 | 0,65 | 5.193 | 362 | Poison II, Bleed II, Brutality II, Cooldown Recovery II, Deliberation |  |
| Skyfall | 62.513 | 1,35 | 7.116 | 445 | Considered Casting, Inexorable Critical, Concentrated Area, Extraction, Cold Mastery |  cond. |
| Rain of Arrows | 48.834 | 1,00 | 4.821 | 235 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 47.776 | 1,56 | 6.370 | 304 | Considered Casting, Concentrated Area, Extraction, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 0,78 | 5.235 | 232 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  cond. |
| Supercharged Slam | 36.675 | 0,70 | 5.584 | 205 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |

### Martial Artist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 209.238 | 0,74 | 4.325 | 905 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Thunderous Impact | 148.876 | 1,01 | 4.887 | 728 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 102.484 | 0,80 | 5.027 | 515 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Brutality II |  cond. |
| Anchor Drop | 101.570 | 0,94 | 4.438 | 451 | Bleed II, Poison II, Brutality II, Heft, Deliberation |  |
| Arohongui's Bloodmoon | 84.001 | 0,95 | 4.213 | 354 | Inexorable Critical, Extraction, Elemental Penetration, Deliberation, Elemental Focus |  |
| Oil Barrage | 67.686 | 1,20 | 4.847 | 328 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Hit and Run |  cond. |
| Rain of Arrows | 53.010 | 1,08 | 4.036 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |
| Supercharged Slam | 46.520 | 0,88 | 4.546 | 211 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Skyfall | 41.493 | 0,90 | 5.157 | 214 | Extraction, Inexorable Critical, Considered Casting, Concentrated Area, Chaos Attunement |  cond. |
| Poisonburst Arrow | 32.045 | 1,47 | 3.882 | 124 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |

### Master at Arms

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.938 | 1.161 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Thunderous Impact | 159.810 | 1,09 | 5.162 | 825 | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Hammer of the Gods | 139.151 | 1,08 | 4.514 | 628 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Anchor Drop | 118.760 | 1,10 | 4.621 | 549 | Bleed III, Brutality II, Deliberation, Close Combat II, Heft |  |
| Oil Barrage | 62.894 | 1,11 | 4.459 | 280 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  cond. |
| Supercharged Slam | 62.639 | 1,19 | 4.543 | 285 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Arohongui's Bloodmoon | 57.337 | 0,65 | 3.785 | 217 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Elemental Penetration |  |
| Rain of Arrows | 49.231 | 1,00 | 4.571 | 225 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Rend | 40.824 | 1,20 | 4.905 | 200 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |
| Wind Serpent's Fury | 40.020 | 1,23 | 3.964 | 159 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  cond. |

### Oracle

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 237.701 | 0,84 | 4.449 | 1.058 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Arohongui's Bloodmoon | 150.545 | 1,70 | 4.623 | 696 | Elemental Focus, Inexorable Critical, Cold Attunement, Deliberation, Considered Casting |  |
| Thunderous Impact | 113.727 | 0,77 | 4.888 | 556 | Lightning Attunement, Elemental Penetration, Close Combat II, Elemental Armament II, Elemental Focus |  |
| Hammer of the Gods | 97.557 | 0,76 | 5.056 | 493 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  cond. |
| Skyfall | 60.203 | 1,30 | 4.965 | 299 | Considered Casting, Inexorable Critical, Extraction, Concentrated Area, Cold Attunement |  cond. |
| Oil Barrage | 55.610 | 0,98 | 4.809 | 267 | Hit and Run, Concentrated Area, Pure Brutality, Heft, Close Combat II |  cond. |
| Rain of Arrows | 52.237 | 1,07 | 4.478 | 234 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  cond. |
| Firestorm | 44.760 | 1,46 | 4.518 | 202 | Considered Casting, Concentrated Area, Hourglass, Elemental Penetration, Elemental Focus |  |
| Anchor Drop | 33.610 | 0,31 | 7.036 | 236 | Bleed III, Pure Brutality, Cooldown Recovery II, Runic Infusion, Heft |  |
| Snap | 32.667 | 1,56 | 4.624 | 151 | Considered Casting, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |

### Pathfinder

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 1,05 | 3.861 | 1.144 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 161.417 | 1,25 | 4.147 | 669 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  cond. |
| Thunderous Impact | 156.491 | 1,07 | 4.671 | 731 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Anchor Drop | 90.463 | 0,84 | 4.375 | 396 | Bleed II, Poison II, Brutality II, Heft, Deliberation |  |
| Arohongui's Bloodmoon | 66.332 | 0,75 | 3.715 | 246 | Inexorable Critical, Elemental Focus, Elemental Penetration, Deliberation, Cold Attunement |  |
| Oil Barrage | 61.954 | 1,10 | 4.491 | 278 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  cond. |
| Supercharged Slam | 58.172 | 1,11 | 4.330 | 252 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.240 | 0,96 | 4.081 | 193 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Crushing Earth | 45.980 | 1,42 | 3.715 | 171 | Poison II, Bleed II, Inexorable Critical, Brutality II, Considered Casting |  |
| Boneshatter | 38.033 | 1,07 | 4.663 | 177 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |

### Ritualist

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 295.770 | 1,04 | 3.832 | 1.133 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 167.230 | 1,30 | 4.124 | 690 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Thunderous Impact | 163.785 | 1,11 | 4.439 | 727 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Anchor Drop | 122.898 | 1,14 | 4.257 | 523 | Bleed II, Poison II, Brutality II, Deliberation, Close Combat II |  |
| Supercharged Slam | 64.216 | 1,22 | 4.257 | 273 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Arohongui's Bloodmoon | 62.647 | 0,71 | 3.748 | 235 | Inexorable Critical, Elemental Focus, Elemental Penetration, Deliberation, Cold Attunement |  |
| Oil Barrage | 54.579 | 0,96 | 4.503 | 246 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 54.450 | 1,11 | 3.721 | 203 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Crushing Earth | 44.894 | 1,39 | 3.748 | 168 | Poison II, Bleed II, Inexorable Critical, Brutality II, Considered Casting |  |
| Devour | 40.257 | 1,27 | 4.192 | 169 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |

### Shaman

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 230.921 | 0,81 | 4.439 | 1.025 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Arohongui's Bloodmoon | 140.119 | 1,59 | 4.603 | 645 | Elemental Focus, Deliberation, Inexorable Critical, Cold Attunement, Considered Casting |  |
| Thunderous Impact | 117.479 | 0,80 | 4.856 | 570 | Close Combat II, Lightning Mastery, Elemental Armament II, Lightning Attunement, Elemental Focus |  |
| Hammer of the Gods | 95.741 | 0,74 | 5.022 | 481 | Bleed III, Inexorable Critical, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Skyfall | 53.192 | 1,15 | 4.950 | 263 | Considered Casting, Concentrated Area, Inexorable Critical, Extraction, Cold Attunement |  cond. |
| Oil Barrage | 51.467 | 0,91 | 4.756 | 245 | Hit and Run, Concentrated Area, Brutality II, Heft, Close Combat II |  cond. |
| Rain of Arrows | 48.026 | 0,98 | 4.429 | 213 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 47.577 | 1,55 | 4.514 | 215 | Considered Casting, Concentrated Area, Hourglass, Elemental Focus, Deliberation |  |
| Anchor Drop | 32.642 | 0,30 | 7.027 | 229 | Bleed III, Pure Brutality, Cooldown Recovery II, Runic Infusion, Heft |  |
| Snap | 30.718 | 1,46 | 4.619 | 142 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |

### Smith of Kitava

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 0,78 | 4.154 | 923 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 118.739 | 0,92 | 4.807 | 571 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Arohongui's Bloodmoon | 116.495 | 1,32 | 4.382 | 510 | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Considered Casting |  |
| Anchor Drop | 109.110 | 1,01 | 4.870 | 531 | Bleed III, Cooldown Recovery II, Brutality II, Deliberation, Close Combat II |  |
| Thunderous Impact | 90.385 | 0,62 | 4.939 | 446 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Supercharged Slam | 49.451 | 0,94 | 4.691 | 232 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Skyfall | 46.303 | 1,00 | 5.027 | 233 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Cold Attunement |  cond. |
| Oil Barrage | 45.959 | 0,81 | 4.781 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 44.800 | 0,91 | 4.190 | 188 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 37.009 | 1,21 | 4.111 | 152 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |

### Spirit Walker

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 298.896 | 1,05 | 3.730 | 1.115 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 168.742 | 1,31 | 4.013 | 677 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Thunderous Impact | 168.205 | 1,14 | 4.322 | 727 | Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Anchor Drop | 124.077 | 1,15 | 4.142 | 514 | Bleed II, Poison II, Brutality II, Deliberation, Close Combat II |  |
| Arohongui's Bloodmoon | 65.975 | 0,75 | 3.647 | 241 | Inexorable Critical, Elemental Focus, Elemental Penetration, Cold Attunement, Deliberation |  |
| Supercharged Slam | 64.772 | 1,23 | 4.142 | 268 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 57.064 | 1,01 | 4.382 | 250 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 56.851 | 1,16 | 3.625 | 206 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Crushing Earth | 45.537 | 1,41 | 3.647 | 166 | Poison II, Bleed II, Inexorable Critical, Brutality II, Considered Casting |  |
| Devour | 40.618 | 1,28 | 4.079 | 166 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |

### Stormweaver

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 205.438 | 0,72 | 5.457 | 1.121 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Arohongui's Bloodmoon | 130.206 | 1,47 | 6.227 | 811 | Elemental Focus, Cold Attunement, Deliberation, Inexorable Critical, Heavy Projectiles II |  |
| Thunderous Impact | 115.417 | 0,79 | 5.499 | 635 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Hammer of the Gods | 85.524 | 0,66 | 4.967 | 425 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  cond. |
| Anchor Drop | 65.200 | 0,60 | 4.861 | 317 | Bleed II, Poison II, Brutality II, Heft, Cooldown Recovery II |  |
| Skyfall | 53.287 | 1,15 | 6.047 | 322 | Extraction, Inexorable Critical, Considered Casting, Concentrated Area, Cold Attunement |  cond. |
| Oil Barrage | 44.813 | 0,79 | 5.410 | 242 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  cond. |
| Supercharged Slam | 39.089 | 0,74 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 0,73 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 31.452 | 1,03 | 5.887 | 185 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |

### Tactician

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 1,04 | 3.858 | 1.137 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Thunderous Impact | 144.988 | 0,99 | 4.613 | 669 | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Hammer of the Gods | 125.550 | 0,97 | 4.445 | 558 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Anchor Drop | 115.273 | 1,07 | 4.445 | 512 | Bleed II, Brutality II, Deliberation, Close Combat II, Heft |  |
| Arohongui's Bloodmoon | 56.999 | 0,65 | 3.707 | 211 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Elemental Penetration |  |
| Supercharged Slam | 56.481 | 1,07 | 4.468 | 252 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 55.977 | 0,99 | 4.311 | 241 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 47.490 | 0,97 | 3.812 | 181 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 37.980 | 1,07 | 4.225 | 160 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Rend | 36.921 | 1,09 | 4.468 | 165 | Bleed II, Brutality II, Concentrated Area, Heavy Swing, Heft |  cond. |

### Titan

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 329.128 | 1,16 | 4.728 | 1.556 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 191.147 | 1,48 | 5.496 | 1.051 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Anchor Drop | 179.923 | 1,66 | 5.576 | 1.003 | Bleed III, Brutality II, Cooldown Recovery II, Deliberation, Close Combat II |  |
| Arohongui's Bloodmoon | 171.125 | 1,94 | 5.005 | 857 | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Heavy Projectiles II |  |
| Thunderous Impact | 126.473 | 0,86 | 5.660 | 716 | Lightning Attunement, Close Combat II, Elemental Armament II, Elemental Focus, Lightning Mastery |  |
| Supercharged Slam | 75.971 | 1,44 | 5.364 | 407 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 71.006 | 1,26 | 5.498 | 390 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Skyfall | 68.169 | 1,47 | 5.761 | 393 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Cold Attunement |  cond. |
| Rain of Arrows | 58.553 | 1,19 | 4.814 | 282 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Guillotine | 57.549 | 1,83 | 5.443 | 313 | Deep Cuts II, Brutality II, Deliberation, Swift Affliction II, Close Combat II |  |

### Warbringer

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 0,78 | 4.163 | 926 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Arohongui's Bloodmoon | 116.495 | 1,32 | 4.409 | 514 | Inexorable Critical, Cold Attunement, Elemental Focus, Deliberation, Considered Casting |  |
| Hammer of the Gods | 115.470 | 0,90 | 4.787 | 553 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  cond. |
| Anchor Drop | 109.110 | 1,01 | 4.850 | 529 | Bleed III, Cooldown Recovery II, Brutality II, Deliberation, Close Combat II |  |
| Thunderous Impact | 90.385 | 0,62 | 4.916 | 444 | Lightning Attunement, Elemental Penetration, Elemental Armament II, Elemental Focus, Close Combat II |  |
| Supercharged Slam | 48.139 | 0,92 | 4.679 | 225 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Skyfall | 46.303 | 1,00 | 4.998 | 231 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Cold Attunement |  cond. |
| Oil Barrage | 45.959 | 0,81 | 4.787 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 44.781 | 0,91 | 4.218 | 189 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  cond. |
| Firestorm | 36.102 | 1,18 | 4.120 | 149 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |

### Witchhunter

| Habilidad | DPS | Ventaja | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|---|
| Detonate Dead | 310.278 | 1,09 | 4.318 | 1.340 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Thunderous Impact | 152.619 | 1,04 | 5.079 | 775 | Lightning Attunement, Elemental Armament II, Elemental Focus, Close Combat II, Lightning Mastery |  |
| Hammer of the Gods | 132.158 | 1,03 | 4.888 | 646 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  cond. |
| Anchor Drop | 127.695 | 1,18 | 4.445 | 568 | Bleed II, Brutality II, Deliberation, Close Combat II, Heft |  |
| Arohongui's Bloodmoon | 59.999 | 0,68 | 4.020 | 241 | Inexorable Critical, Extraction, Deliberation, Elemental Focus, Elemental Penetration |  |
| Supercharged Slam | 59.453 | 1,13 | 4.904 | 292 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 58.923 | 1,04 | 4.748 | 280 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  cond. |
| Rain of Arrows | 49.989 | 1,02 | 4.268 | 213 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  cond. |
| Boneshatter | 39.979 | 1,12 | 4.524 | 181 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Rend | 38.864 | 1,14 | 4.904 | 191 | Bleed II, Brutality II, Concentrated Area, Heavy Swing, Heft |  cond. |

