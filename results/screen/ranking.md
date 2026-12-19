# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **2981 de 2900** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 4993. Habilidades sin daño propio (auras, buffs, etc.): 125.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB). EHP? = EHP más de 5× la mediana global (no fiable; Blood Mage sale siempre con ~208.000). Abyssal Lich no sale: PoB 0.26 no trae sus nodos de ascensión. Detonate Dead y similares dependen de la vida del cadáver que PoB supone: pendiente de revisar.

## Top 40 global por DPS

| Ascensión | Habilidad | DPS | EHP | Vida | ES | Arma | Soportes |  |
|---|---|---|---|---|---|---|---|---|
| Gemling Legionnaire | Detonate Dead | 341.067 | 3.994 | 1768 | 0 | Permafrost Staff | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Titan | Detonate Dead | 329.128 | 4.728 | 2046 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Acolyte of Chayula | Detonate Dead | 326.636 | 4.225 | 1722 | 242 | Permafrost Staff | Concentrated Area, Inexorable Critical, Bleed III, Deliberation, Brutality II |  |
| Infernalist | Detonate Dead | 317.829 | 6.132 | 1847 | 1717 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Witchhunter | Detonate Dead | 310.278 | 4.318 | 1730 | 0 | Permafrost Staff | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Spirit Walker | Detonate Dead | 298.896 | 3.730 | 1733 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Pathfinder | Detonate Dead | 296.257 | 3.861 | 1733 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Amazon | Detonate Dead | 296.257 | 3.730 | 1733 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Ritualist | Detonate Dead | 295.770 | 3.832 | 1782 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Master at Arms | Detonate Dead | 294.764 | 3.938 | 1739 | 0 | Permafrost Staff | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Knight | Detonate Dead | 294.764 | 3.980 | 1730 | 0 | Permafrost Staff | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Tactician | Detonate Dead | 294.764 | 3.858 | 1730 | 0 | Permafrost Staff | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Deadeye | Detonate Dead | 292.039 | 3.690 | 1733 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Blood Mage | Detonate Dead | 274.692 | 208054 | 1968 | 1027 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  EHP? |
| Assassin | Detonate Dead | 258.017 | 4.225 | 1722 | 242 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Oracle | Detonate Dead | 237.701 | 4.449 | 1709 | 220 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Shaman | Detonate Dead | 230.921 | 4.439 | 1709 | 236 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Invoker | Detonate Dead | 229.690 | 4.301 | 1722 | 270 | Permafrost Staff | Bleed III, Concentrated Area, Inexorable Critical, Deliberation, Considered Casting |  |
| Warbringer | Detonate Dead | 222.312 | 4.163 | 1770 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Smith of Kitava | Detonate Dead | 222.312 | 4.154 | 1775 | 0 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Infiltrator | Detonate Dead | 210.443 | 4.240 | 1722 | 242 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Lich | Detonate Dead | 209.293 | 5.893 | 1798 | 1154 | Permafrost Staff | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Martial Artist | Detonate Dead | 209.238 | 4.325 | 1733 | 270 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Stormweaver | Detonate Dead | 205.438 | 5.457 | 1701 | 1065 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Assassin | Hammer of the Gods | 201.033 | 4.371 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Titan | Hammer of the Gods | 191.147 | 5.496 | 2422 | 0 | Ruination Maul | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  |
| Chronomancer | Detonate Dead | 191.067 | 5.457 | 1701 | 1065 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Disciple of Varashta | Detonate Dead | 186.065 | 7.184 | 1701 | 1192 | Permafrost Staff | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Amazon | Hammer of the Gods | 170.416 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Spirit Walker | Hammer of the Gods | 168.742 | 4.013 | 1890 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  |
| Ritualist | Hammer of the Gods | 167.230 | 4.124 | 1944 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  |
| Pathfinder | Hammer of the Gods | 161.417 | 4.147 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Infiltrator | Hammer of the Gods | 156.188 | 4.385 | 1890 | 186 | Ruination Maul | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Deadeye | Hammer of the Gods | 155.022 | 3.981 | 1911 | 0 | Ruination Maul | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Acolyte of Chayula | Hammer of the Gods | 152.710 | 4.922 | 1985 | 186 | Ruination Maul | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  |
| Gemling Legionnaire | Hammer of the Gods | 142.499 | 5.002 | 2230 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Master at Arms | Hammer of the Gods | 139.151 | 4.514 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Knight | Hammer of the Gods | 135.788 | 4.493 | 1961 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Witchhunter | Hammer of the Gods | 132.158 | 4.888 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Tactician | Hammer of the Gods | 125.550 | 4.445 | 2003 | 0 | Ruination Maul | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

Sin las filas con EHP no fiable (más de 5× la mediana; ver «EHP?»).

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Infernalist | Detonate Dead | 1.949 | 317.829 | 6.132 |  |
| Titan | Detonate Dead | 1.556 | 329.128 | 4.728 |  |
| Acolyte of Chayula | Detonate Dead | 1.380 | 326.636 | 4.225 |  |
| Gemling Legionnaire | Detonate Dead | 1.362 | 341.067 | 3.994 |  |
| Witchhunter | Detonate Dead | 1.340 | 310.278 | 4.318 |  |
| Disciple of Varashta | Detonate Dead | 1.337 | 186.065 | 7.184 |  |
| Lich | Detonate Dead | 1.233 | 209.293 | 5.893 |  |
| Knight | Detonate Dead | 1.173 | 294.764 | 3.980 |  |
| Master at Arms | Detonate Dead | 1.161 | 294.764 | 3.938 |  |
| Pathfinder | Detonate Dead | 1.144 | 296.257 | 3.861 |  |
| Tactician | Detonate Dead | 1.137 | 294.764 | 3.858 |  |
| Ritualist | Detonate Dead | 1.133 | 295.770 | 3.832 |  |
| Stormweaver | Detonate Dead | 1.121 | 205.438 | 5.457 |  |
| Spirit Walker | Detonate Dead | 1.115 | 298.896 | 3.730 |  |
| Amazon | Detonate Dead | 1.105 | 296.257 | 3.730 |  |
| Assassin | Detonate Dead | 1.090 | 258.017 | 4.225 |  |
| Deadeye | Detonate Dead | 1.078 | 292.039 | 3.690 |  |
| Oracle | Detonate Dead | 1.058 | 237.701 | 4.449 |  |
| Titan | Hammer of the Gods | 1.051 | 191.147 | 5.496 |  |
| Chronomancer | Detonate Dead | 1.043 | 191.067 | 5.457 |  |
| Shaman | Detonate Dead | 1.025 | 230.921 | 4.439 |  |
| Invoker | Detonate Dead | 988 | 229.690 | 4.301 |  |
| Warbringer | Detonate Dead | 926 | 222.312 | 4.163 |  |
| Smith of Kitava | Detonate Dead | 923 | 222.312 | 4.154 |  |
| Martial Artist | Detonate Dead | 905 | 209.238 | 4.325 |  |
| Infiltrator | Detonate Dead | 892 | 210.443 | 4.240 |  |
| Assassin | Hammer of the Gods | 879 | 201.033 | 4.371 |  |
| Acolyte of Chayula | Hammer of the Gods | 752 | 152.710 | 4.922 |  |
| Gemling Legionnaire | Hammer of the Gods | 713 | 142.499 | 5.002 |  |
| Ritualist | Hammer of the Gods | 690 | 167.230 | 4.124 |  |
| Infiltrator | Hammer of the Gods | 685 | 156.188 | 4.385 |  |
| Amazon | Hammer of the Gods | 684 | 170.416 | 4.013 |  |
| Spirit Walker | Hammer of the Gods | 677 | 168.742 | 4.013 |  |
| Pathfinder | Hammer of the Gods | 669 | 161.417 | 4.147 |  |
| Witchhunter | Hammer of the Gods | 646 | 132.158 | 4.888 |  |
| Master at Arms | Hammer of the Gods | 628 | 139.151 | 4.514 |  |
| Deadeye | Hammer of the Gods | 617 | 155.022 | 3.981 |  |
| Knight | Hammer of the Gods | 610 | 135.788 | 4.493 |  |
| Smith of Kitava | Hammer of the Gods | 571 | 118.739 | 4.807 |  |
| Tactician | Hammer of the Gods | 558 | 125.550 | 4.445 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|
| Gemling Legionnaire | 191 | 341.067 | Detonate Dead | 1.362 | Detonate Dead |
| Titan | 190 | 329.128 | Detonate Dead | 1.556 | Detonate Dead |
| Acolyte of Chayula | 195 | 326.636 | Detonate Dead | 1.380 | Detonate Dead |
| Infernalist | 192 | 317.829 | Detonate Dead | 1.949 | Detonate Dead |
| Witchhunter | 191 | 310.278 | Detonate Dead | 1.340 | Detonate Dead |
| Spirit Walker | 193 | 298.896 | Detonate Dead | 1.115 | Detonate Dead |
| Pathfinder | 195 | 296.257 | Detonate Dead | 1.144 | Detonate Dead |
| Amazon | 191 | 296.257 | Detonate Dead | 1.105 | Detonate Dead |
| Ritualist | 192 | 295.770 | Detonate Dead | 1.133 | Detonate Dead |
| Tactician | 191 | 294.764 | Detonate Dead | 1.137 | Detonate Dead |
| Master at Arms | 195 | 294.764 | Detonate Dead | 1.161 | Detonate Dead |
| Knight | 191 | 294.764 | Detonate Dead | 1.173 | Detonate Dead |
| Deadeye | 192 | 292.039 | Detonate Dead | 1.078 | Detonate Dead |
| Blood Mage | 192 | 274.692 | Detonate Dead | 57.151 | Detonate Dead |
| Assassin | 190 | 258.017 | Detonate Dead | 1.090 | Detonate Dead |
| Oracle | 192 | 237.701 | Detonate Dead | 1.058 | Detonate Dead |
| Shaman | 191 | 230.921 | Detonate Dead | 1.025 | Detonate Dead |
| Invoker | 193 | 229.690 | Detonate Dead | 988 | Detonate Dead |
| Warbringer | 192 | 222.312 | Detonate Dead | 926 | Detonate Dead |
| Smith of Kitava | 193 | 222.312 | Detonate Dead | 923 | Detonate Dead |
| Infiltrator | 192 | 210.443 | Detonate Dead | 892 | Detonate Dead |
| Lich | 190 | 209.293 | Detonate Dead | 1.233 | Detonate Dead |
| Martial Artist | 193 | 209.238 | Detonate Dead | 905 | Detonate Dead |
| Stormweaver | 191 | 205.438 | Detonate Dead | 1.121 | Detonate Dead |
| Chronomancer | 194 | 191.067 | Detonate Dead | 1.043 | Detonate Dead |
| Disciple of Varashta | 191 | 186.065 | Detonate Dead | 1.337 | Detonate Dead |

## Top 10 por clase de ascensión (por DPS)

### Acolyte of Chayula

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 326.636 | 4.225 | 1.380 | Concentrated Area, Inexorable Critical, Bleed III, Deliberation, Brutality II |  |
| Hammer of the Gods | 152.710 | 4.922 | 752 | Poison II, Concentrated Area, Inexorable Critical, Bleed II, Deliberation |  |
| Rain of Arrows | 102.328 | 3.943 | 403 | Concentrated Area, Hourglass, Deliberation, Inexorable Critical, Close Combat II |  |
| Oil Barrage | 92.428 | 4.740 | 438 | Bleed III, Concentrated Area, Hit and Run, Inexorable Critical, Brutality II |  |
| Poisonburst Arrow | 61.477 | 3.792 | 233 | Poison II, Inexorable Critical, Hit and Run, Deliberation, Close Combat II |  |
| Supercharged Slam | 55.730 | 4.504 | 251 | Bleed III, Concentrated Area, Inexorable Critical, Heavy Swing, Brutality II |  |
| Plasma Blast | 54.435 | 5.268 | 287 | Hit and Run, Deliberation, Close Combat II, Ballistics, Double Barrel III |  |
| Firestorm | 51.334 | 4.441 | 228 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Inexorable Critical |  |
| Vaulting Impact | 45.328 | 4.181 | 190 | Poison II, Inexorable Critical, Concentrated Area, Bleed II, Hit and Run |  |
| Wind Blast | 43.682 | 4.358 | 190 | Poison II, Inexorable Critical, Concentrated Area, Hit and Run, Close Combat II |  |

### Amazon

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 3.730 | 1.105 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 170.416 | 4.013 | 684 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Supercharged Slam | 64.555 | 4.187 | 270 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 62.156 | 3.625 | 225 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Oil Barrage | 57.308 | 4.382 | 251 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Devour | 41.911 | 4.079 | 171 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 40.609 | 3.604 | 146 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Flicker Strike | 39.875 | 3.604 | 144 | Bleed II, Inexorable Critical, Concentrated Area, Hourglass, Pure Brutality |  |
| Wind Serpent's Fury | 39.329 | 3.774 | 148 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Vaulting Impact | 38.607 | 3.604 | 139 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Assassin

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 258.017 | 4.225 | 1.090 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 201.033 | 4.371 | 879 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Oil Barrage | 85.048 | 4.696 | 399 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Rain of Arrows | 68.215 | 3.943 | 269 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Supercharged Slam | 58.403 | 4.405 | 257 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Wind Serpent's Fury | 51.283 | 4.093 | 210 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Boneshatter | 51.134 | 4.371 | 223 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 48.455 | 3.960 | 192 | Bleed II, Poison II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Poisonburst Arrow | 40.983 | 3.792 | 155 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Wind Blast | 39.867 | 4.181 | 167 | Poison II, Inexorable Critical, Bleed II, Concentrated Area, Brutality II |  |

### Blood Mage

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 274.692 | 208054 | 57.151 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  EHP? |
| Hammer of the Gods | 87.613 | 208054 | 18.228 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  EHP? |
| Firestorm | 46.442 | 208054 | 9.663 | Considered Casting, Extraction, Concentrated Area, Inexorable Critical, Hourglass |  EHP? |
| Oil Barrage | 45.438 | 208054 | 9.454 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  EHP? |
| Rain of Arrows | 39.646 | 208054 | 8.248 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  EHP? |
| Supercharged Slam | 37.459 | 208054 | 7.794 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  EHP? |
| Bone Cage | 29.292 | 208054 | 6.094 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  EHP? |
| Sunder | 25.699 | 208054 | 5.347 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  EHP? |
| Boneshatter | 24.479 | 208054 | 5.093 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Inexorable Critical |  EHP? |
| Devour | 23.572 | 208054 | 4.904 | Bleed III, Concentrated Area, Pure Brutality, Hit and Run, Heavy Swing |  EHP? |

### Chronomancer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 191.067 | 5.457 | 1.043 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 87.042 | 4.967 | 432 | Poison II, Bleed II, Concentrated Area, Heavy Swing, Brutality II |  |
| Oil Barrage | 45.938 | 5.410 | 249 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Supercharged Slam | 39.089 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 30.776 | 5.887 | 181 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 27.962 | 5.153 | 144 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 26.677 | 5.112 | 136 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Cold Mastery |  |
| Boneshatter | 26.075 | 4.967 | 130 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Ember Fusillade | 25.499 | 5.558 | 142 | Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation, Extraction |  |

### Deadeye

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 292.039 | 3.690 | 1.078 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 155.022 | 3.981 | 617 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Oil Barrage | 61.849 | 4.256 | 263 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  |
| Supercharged Slam | 58.172 | 4.156 | 242 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.970 | 3.836 | 184 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Boneshatter | 37.105 | 4.419 | 164 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 35.758 | 3.725 | 133 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Devour | 35.575 | 4.091 | 146 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Plasma Blast | 34.453 | 4.453 | 153 | Hit and Run, Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus |  |
| Vaulting Impact | 34.225 | 3.522 | 121 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Disciple of Varashta

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 186.065 | 7.184 | 1.337 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.524 | 6.038 | 516 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  |
| Oil Barrage | 44.813 | 6.139 | 275 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Supercharged Slam | 39.089 | 6.013 | 235 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 6.009 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 30.750 | 7.448 | 229 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 27.297 | 6.907 | 189 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 25.864 | 6.859 | 177 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Cold Mastery |  |
| Boneshatter | 25.778 | 6.038 | 156 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Sunder | 25.497 | 6.226 | 159 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Runic Infusion |  |

### Gemling Legionnaire

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 341.067 | 3.994 | 1.362 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 142.499 | 5.002 | 713 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Supercharged Slam | 65.821 | 5.047 | 332 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 65.210 | 4.741 | 309 | Bleed III, Concentrated Area, Brutality II, Heft, Hit and Run |  |
| Rain of Arrows | 64.917 | 4.151 | 269 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Boneshatter | 46.419 | 4.752 | 221 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Bone Cage | 43.717 | 3.922 | 171 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Heft |  |
| Wind Blast | 42.511 | 4.191 | 178 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Wind Serpent's Fury | 41.935 | 4.077 | 171 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Devour | 38.529 | 5.084 | 196 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |

### Infernalist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 317.829 | 6.132 | 1.949 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.488 | 4.825 | 413 | Poison II, Bleed III, Concentrated Area, Heavy Swing, Brutality II |  |
| Firestorm | 50.068 | 7.243 | 363 | Considered Casting, Extraction, Concentrated Area, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 4.378 | 194 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  |
| Bone Cage | 42.173 | 5.996 | 253 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Rain of Arrows | 39.149 | 4.695 | 184 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Supercharged Slam | 36.675 | 5.354 | 196 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Comet | 33.277 | 6.228 | 207 | Concentrated Area, Elemental Focus, Inexorable Critical, Cold Attunement, Considered Casting |  |
| Profane Ritual | 27.981 | 9.359 | 262 | Acute Affliction, Considered Casting, Derange, Hourglass, Acrimony |  |
| Thrashing Vines | 26.471 | 6.797 | 180 | Bleed III, Concentrated Area, Pure Brutality, Heft, Considered Casting |  |

### Infiltrator

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 210.443 | 4.240 | 892 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 156.188 | 4.385 | 685 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Oil Barrage | 68.621 | 4.710 | 323 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Rain of Arrows | 56.086 | 3.957 | 222 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Supercharged Slam | 47.947 | 4.419 | 212 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Wind Serpent's Fury | 40.152 | 4.108 | 165 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Boneshatter | 39.672 | 4.385 | 174 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 37.586 | 3.975 | 149 | Bleed II, Poison II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Devour | 30.776 | 4.747 | 146 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Poisonburst Arrow | 30.352 | 3.806 | 116 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |

### Invoker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 229.690 | 4.301 | 988 | Bleed III, Concentrated Area, Inexorable Critical, Deliberation, Considered Casting |  |
| Hammer of the Gods | 108.901 | 5.005 | 545 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  |
| Oil Barrage | 69.402 | 4.824 | 335 | Bleed III, Inexorable Critical, Concentrated Area, Hit and Run, Brutality II |  |
| Rain of Arrows | 63.646 | 4.015 | 256 | Concentrated Area, Hourglass, Inexorable Critical, Deliberation, Close Combat II |  |
| Supercharged Slam | 48.551 | 4.524 | 220 | Bleed III, Heavy Swing, Concentrated Area, Inexorable Critical, Pure Brutality |  |
| Firestorm | 37.737 | 4.441 | 168 | Fire Penetration II, Considered Casting, Concentrated Area, Inexorable Critical, Hourglass |  |
| Plasma Blast | 37.495 | 5.358 | 201 | Hit and Run, Elemental Penetration, Elemental Armament II, Elemental Focus, Deliberation |  |
| Poisonburst Arrow | 33.346 | 3.861 | 129 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Vaulting Impact | 32.711 | 4.254 | 139 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Heavy Swing |  |
| Snap | 31.564 | 4.228 | 133 | Inexorable Critical, Considered Casting, Concentrated Area, Elemental Focus, Deliberation |  |

### Knight

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 3.980 | 1.173 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 135.788 | 4.493 | 610 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Supercharged Slam | 61.098 | 4.517 | 276 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 56.092 | 4.449 | 250 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  |
| Rain of Arrows | 45.008 | 4.151 | 187 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Wind Serpent's Fury | 38.043 | 4.005 | 152 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Boneshatter | 36.499 | 4.493 | 164 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |
| Bone Cage | 35.636 | 3.934 | 140 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 34.990 | 4.005 | 140 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |
| Plasma Blast | 33.942 | 4.588 | 156 | Hit and Run, Elemental Penetration, Lightning Attunement, Elemental Armament II, Elemental Focus |  |

### Lich

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 209.293 | 5.893 | 1.233 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 93.856 | 5.185 | 487 | Poison II, Bleed III, Concentrated Area, Inexorable Critical, Brutality II |  |
| Rain of Arrows | 48.834 | 4.821 | 235 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 47.776 | 6.370 | 304 | Considered Casting, Concentrated Area, Extraction, Deliberation, Hourglass |  |
| Oil Barrage | 44.393 | 5.235 | 232 | Hit and Run, Concentrated Area, Pure Brutality, Bleed III, Heft |  |
| Supercharged Slam | 36.675 | 5.584 | 205 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Bone Cage | 27.881 | 5.817 | 162 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Boneshatter | 26.180 | 5.165 | 135 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Heavy Swing |  |
| Snap | 25.571 | 4.989 | 128 | Inexorable Critical, Considered Casting, Concentrated Area, Extraction, Deliberation |  |
| Sunder | 25.177 | 5.650 | 142 | Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II, Runic Infusion |  |

### Martial Artist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 209.238 | 4.325 | 905 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 102.484 | 5.027 | 515 | Poison II, Bleed II, Concentrated Area, Inexorable Critical, Brutality II |  |
| Oil Barrage | 67.686 | 4.847 | 328 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Hit and Run |  |
| Rain of Arrows | 53.010 | 4.036 | 214 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  |
| Supercharged Slam | 46.520 | 4.546 | 211 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Poisonburst Arrow | 32.045 | 3.882 | 124 | Poison II, Inexorable Critical, Brutality II, Hit and Run, Deliberation |  |
| Devour | 30.925 | 4.881 | 151 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Hit and Run |  |
| Vaulting Impact | 30.791 | 4.276 | 132 | Poison II, Bleed II, Inexorable Critical, Concentrated Area, Brutality II |  |
| Firestorm | 30.451 | 4.492 | 137 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Plasma Blast | 29.546 | 5.382 | 159 | Hit and Run, Elemental Penetration, Bleed III, Deliberation, Close Combat II |  |

### Master at Arms

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 3.938 | 1.161 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 139.151 | 4.514 | 628 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Oil Barrage | 62.894 | 4.459 | 280 | Bleed II, Brutality II, Concentrated Area, Heft, Hit and Run |  |
| Supercharged Slam | 62.639 | 4.543 | 285 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 49.231 | 4.571 | 225 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Wind Serpent's Fury | 40.020 | 3.964 | 159 | Bleed I, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Boneshatter | 37.316 | 4.514 | 168 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |
| Wind Blast | 37.247 | 3.964 | 148 | Bleed II, Concentrated Area, Brutality II, Heavy Swing, Heft |  |
| Devour | 36.937 | 4.543 | 168 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Heft |  |
| Bone Cage | 36.002 | 4.331 | 156 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |

### Oracle

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 237.701 | 4.449 | 1.058 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Hammer of the Gods | 97.557 | 5.056 | 493 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  |
| Oil Barrage | 55.610 | 4.809 | 267 | Hit and Run, Concentrated Area, Pure Brutality, Heft, Close Combat II |  |
| Rain of Arrows | 52.237 | 4.478 | 234 | Concentrated Area, Hourglass, Brutality II, Deliberation, Inexorable Critical |  |
| Firestorm | 44.760 | 4.518 | 202 | Considered Casting, Concentrated Area, Hourglass, Elemental Penetration, Elemental Focus |  |
| Snap | 32.667 | 4.624 | 151 | Considered Casting, Inexorable Critical, Concentrated Area, Elemental Focus, Cold Attunement |  |
| Bone Cage | 31.789 | 4.427 | 141 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Sunder | 30.901 | 5.056 | 156 | Heavy Swing, Concentrated Area, Brutality II, Inexorable Critical, Runic Infusion |  |
| Supercharged Slam | 27.620 | 5.830 | 161 | Bleed III, Heavy Swing, Concentrated Area, Pure Brutality, Heft |  |
| Devour | 25.117 | 4.907 | 123 | Bleed III, Concentrated Area, Pure Brutality, Hit and Run, Heavy Swing |  |

### Pathfinder

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 296.257 | 3.861 | 1.144 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 161.417 | 4.147 | 669 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Oil Barrage | 61.954 | 4.491 | 278 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  |
| Supercharged Slam | 58.172 | 4.330 | 252 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 47.240 | 4.081 | 193 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Boneshatter | 38.033 | 4.663 | 177 | Bleed III, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 36.537 | 3.931 | 144 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Devour | 36.216 | 4.262 | 154 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Vaulting Impact | 35.430 | 3.670 | 130 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Blast | 35.271 | 3.670 | 129 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Ritualist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 295.770 | 3.832 | 1.133 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 167.230 | 4.124 | 690 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  |
| Supercharged Slam | 64.216 | 4.257 | 273 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 54.579 | 4.503 | 246 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 54.450 | 3.721 | 203 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Devour | 40.257 | 4.192 | 169 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 39.001 | 3.701 | 144 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Serpent's Fury | 37.935 | 3.875 | 147 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 37.848 | 3.701 | 140 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Boneshatter | 37.568 | 4.458 | 167 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Shaman

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 230.921 | 4.439 | 1.025 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Hammer of the Gods | 95.741 | 5.022 | 481 | Bleed III, Inexorable Critical, Concentrated Area, Brutality II, Heavy Swing |  |
| Oil Barrage | 51.467 | 4.756 | 245 | Hit and Run, Concentrated Area, Brutality II, Heft, Close Combat II |  |
| Rain of Arrows | 48.026 | 4.429 | 213 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 47.577 | 4.514 | 215 | Considered Casting, Concentrated Area, Hourglass, Elemental Focus, Deliberation |  |
| Snap | 30.718 | 4.619 | 142 | Considered Casting, Concentrated Area, Inexorable Critical, Elemental Focus, Deliberation |  |
| Bone Cage | 30.516 | 4.415 | 135 | Bleed III, Concentrated Area, Inexorable Critical, Pure Brutality, Heft |  |
| Sunder | 27.154 | 5.022 | 136 | Heavy Swing, Concentrated Area, Brutality II, Inexorable Critical, Runic Infusion |  |
| Supercharged Slam | 26.962 | 5.841 | 157 | Bleed III, Heavy Swing, Concentrated Area, Pure Brutality, Heft |  |
| Plasma Blast | 26.606 | 4.797 | 128 | Hit and Run, Bleed III, Deliberation, Close Combat II, Elemental Armament II |  |

### Smith of Kitava

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 4.154 | 923 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 118.739 | 4.807 | 571 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  |
| Supercharged Slam | 49.451 | 4.691 | 232 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 45.959 | 4.781 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 44.800 | 4.190 | 188 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 37.009 | 4.111 | 152 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 29.518 | 4.169 | 123 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Wind Blast | 29.196 | 4.282 | 125 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Devour | 28.446 | 4.691 | 133 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |
| Flicker Strike | 27.641 | 4.131 | 114 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  |

### Spirit Walker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 298.896 | 3.730 | 1.115 | Bleed III, Concentrated Area, Pure Brutality, Considered Casting, Inexorable Critical |  |
| Hammer of the Gods | 168.742 | 4.013 | 677 | Bleed II, Poison II, Concentrated Area, Brutality II, Heavy Swing |  |
| Supercharged Slam | 64.772 | 4.142 | 268 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 57.064 | 4.382 | 250 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 56.851 | 3.625 | 206 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Devour | 40.618 | 4.079 | 166 | Bleed III, Concentrated Area, Pure Brutality, Heavy Swing, Inexorable Critical |  |
| Wind Blast | 39.353 | 3.604 | 142 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Wind Serpent's Fury | 38.267 | 3.774 | 144 | Bleed III, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Vaulting Impact | 38.178 | 3.604 | 138 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |
| Boneshatter | 37.726 | 4.337 | 164 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Close Combat II |  |

### Stormweaver

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 205.438 | 5.457 | 1.121 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 85.524 | 4.967 | 425 | Poison II, Bleed II, Concentrated Area, Brutality II, Heavy Swing |  |
| Oil Barrage | 44.813 | 5.410 | 242 | Hit and Run, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Supercharged Slam | 39.089 | 4.943 | 193 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Rain of Arrows | 35.555 | 4.844 | 172 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 31.452 | 5.887 | 185 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 30.253 | 5.153 | 156 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Comet | 29.227 | 5.112 | 149 | Concentrated Area, Inexorable Critical, Elemental Focus, Cold Attunement, Considered Casting |  |
| Ember Fusillade | 26.118 | 5.558 | 145 | Fire Attunement, Elemental Focus, Controlled Destruction, Deliberation, Extraction |  |
| Boneshatter | 25.778 | 4.967 | 128 | Bleed II, Poison II, Concentrated Area, Heavy Swing, Brutality II |  |

### Tactician

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 294.764 | 3.858 | 1.137 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 125.550 | 4.445 | 558 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Supercharged Slam | 56.481 | 4.468 | 252 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 55.977 | 4.311 | 241 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 47.490 | 3.812 | 181 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Boneshatter | 37.980 | 4.225 | 160 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 36.204 | 3.903 | 141 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Bone Cage | 35.636 | 3.812 | 136 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 35.026 | 3.858 | 135 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Vaulting Impact | 32.683 | 3.858 | 126 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |

### Titan

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 329.128 | 4.728 | 1.556 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Considered Casting |  |
| Hammer of the Gods | 191.147 | 5.496 | 1.051 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  |
| Supercharged Slam | 75.971 | 5.364 | 407 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 71.006 | 5.498 | 390 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 58.553 | 4.814 | 282 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 49.356 | 4.672 | 231 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Inexorable Critical |  |
| Wind Blast | 45.129 | 4.895 | 221 | Bleed III, Concentrated Area, Brutality II, Inexorable Critical, Heavy Swing |  |
| Flicker Strike | 44.643 | 4.697 | 210 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  |
| Bone Cage | 44.543 | 4.745 | 211 | Bleed III, Inexorable Critical, Concentrated Area, Pure Brutality, Heft |  |
| Devour | 42.701 | 5.364 | 229 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |

### Warbringer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 222.312 | 4.163 | 926 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Deliberation |  |
| Hammer of the Gods | 115.470 | 4.787 | 553 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Heavy Swing |  |
| Supercharged Slam | 48.139 | 4.679 | 225 | Bleed III, Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical |  |
| Oil Barrage | 45.959 | 4.787 | 220 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 44.781 | 4.218 | 189 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Firestorm | 36.102 | 4.120 | 149 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Bone Cage | 29.518 | 4.179 | 123 | Bleed III, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Wind Blast | 28.410 | 4.284 | 122 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Inexorable Critical |  |
| Devour | 27.676 | 4.679 | 129 | Bleed III, Brutality II, Concentrated Area, Heavy Swing, Hit and Run |  |
| Flicker Strike | 26.868 | 4.143 | 111 | Bleed III, Inexorable Critical, Brutality II, Concentrated Area, Hourglass |  |

### Witchhunter

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 310.278 | 4.318 | 1.340 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Hammer of the Gods | 132.158 | 4.888 | 646 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Deliberation |  |
| Supercharged Slam | 59.453 | 4.904 | 292 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Oil Barrage | 58.923 | 4.748 | 280 | Bleed III, Brutality II, Concentrated Area, Hit and Run, Heft |  |
| Rain of Arrows | 49.989 | 4.268 | 213 | Brutality II, Concentrated Area, Hourglass, Deliberation, Close Combat II |  |
| Boneshatter | 39.979 | 4.524 | 181 | Bleed II, Poison II, Heavy Swing, Concentrated Area, Brutality II |  |
| Wind Serpent's Fury | 38.110 | 4.356 | 166 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Bone Cage | 37.512 | 4.275 | 160 | Bleed II, Brutality II, Concentrated Area, Considered Casting, Deliberation |  |
| Wind Blast | 36.870 | 4.312 | 159 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |
| Vaulting Impact | 34.404 | 4.312 | 148 | Bleed II, Heavy Swing, Pure Brutality, Concentrated Area, Heft |  |

