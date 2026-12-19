# Fase 1 — cribado: clase de ascensión × habilidad principal

Trabajos hechos: **57 de 2900** (clase × habilidad; cada uno da una fila por ascensión). Filas con daño: 89. Habilidades sin daño propio (auras, buffs, etc.): 22.

**Qué cubre cada número.** Heurístico, no exhaustivo: árbol greedy (objetivo ln DPS + 0,5·ln(Vida+ES)), 5 soportes greedy (sin soportes de linaje), 8 puntos de ascensión greedy, nivel 90, equipo estándar igual para todos (arma blanca de la mejor base con calidad 20; resto raros con +60 vida y +17% a todas las resistencias elementales; base de armadura según los atributos de la clase), sin únicos, sin joyas, sin auras ni buffs extra, configuración de PoB por defecto con jefe pinnacle. Sirve para **cribar**: qué combinaciones merecen la búsqueda profunda (fase 2). Los DPS entre arquetipos (ataque/hechizo/minion) no son del todo comparables con equipo blanco.

⚠ = DPS más de 5× la mediana de esa habilidad en otras ascensiones: revisar a mano (puede ser un bug de PoB).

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
| Infiltrator | Boneshatter | 39.672 | 4.385 | 1890 | 186 | Ruination Maul | Bleed III, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Pathfinder | Wind Serpent's Fury | 36.537 | 3.931 | 1691 | 0 | Grand Spear | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Deadeye | Wind Serpent's Fury | 35.758 | 3.725 | 1691 | 0 | Grand Spear | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Assassin | Plasma Blast | 34.384 | 5.210 | 2027 | 186 | Extravagant Crossbow | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Infiltrator | Plasma Blast | 28.506 | 5.225 | 2027 | 186 | Extravagant Crossbow | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Stormweaver | Bonestorm | 20.857 | 5.152 | 1701 | 1010 | Permafrost Staff | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Chronomancer | Bonestorm | 19.647 | 5.152 | 1701 | 1010 | Permafrost Staff | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Disciple of Varashta | Bonestorm | 19.647 | 6.904 | 1701 | 1145 | Permafrost Staff | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |
| Spirit Walker | Unearth | 16.021 | 3.647 | 1712 | 0 | Permafrost Staff | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Ritualist | Unearth | 15.803 | 3.748 | 1761 | 0 | Permafrost Staff | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Amazon | Unearth | 15.797 | 3.647 | 1712 | 0 | Permafrost Staff | Poison III, Bleed III, Inexorable Critical, Minion Pact II, Concentrated Area |  |
| Lich | Rhoa Mount | 15.149 | 6.833 | 1652 | 1939 | Permafrost Staff | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Infernalist | Rhoa Mount | 14.025 | 7.490 | 1790 | 2734 | Permafrost Staff | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Blood Mage | Rhoa Mount | 14.025 | 208054 | 1859 | 1810 | Permafrost Staff | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Abyssal Lich | Rhoa Mount | 13.706 | 6.436 | 1606 | 1780 | Permafrost Staff | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Master at Arms | Lightning Warp | 12.779 | 3.861 | 1768 | 0 | Permafrost Staff | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Knight | Lightning Warp | 12.779 | 3.896 | 1756 | 0 | Permafrost Staff | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Gemling Legionnaire | Killing Palm | 12.146 | 4.528 | 2013 | 0 | Aegis Quarterstaff | Heavy Swing, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Lich | Tempest Flurry | 11.892 | 4.750 | 1739 | 795 | Aegis Quarterstaff | Hit and Run, Concentrated Area, Inexorable Critical, Runic Infusion, Close Combat II |  |
| Spirit Walker | Entangle | 11.880 | 4.251 | 2006 | 0 | Permafrost Staff | Poison III, Bleed III, Concentrated Area, Brutality II, Considered Casting |  |
| Ritualist | Entangle | 11.718 | 4.368 | 2063 | 0 | Permafrost Staff | Poison II, Bleed II, Concentrated Area, Brutality II, Considered Casting |  |
| Assassin | Ice Nova | 11.646 | 4.114 | 1691 | 242 | Permafrost Staff | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |
| Amazon | Entangle | 11.624 | 4.251 | 2006 | 0 | Permafrost Staff | Poison III, Bleed II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Gemling Legionnaire | Firestorm | 11.567 | 4.972 | 2189 | 0 | Permafrost Staff | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Witchhunter | Firestorm | 10.654 | 4.595 | 2018 | 0 | Permafrost Staff | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Tactician | Killing Palm | 10.392 | 4.210 | 1894 | 0 | Aegis Quarterstaff | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Witchhunter | Killing Palm | 10.392 | 4.660 | 1894 | 0 | Aegis Quarterstaff | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Tactician | Firestorm | 10.112 | 4.595 | 2018 | 0 | Permafrost Staff | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Infiltrator | Ice Nova | 9.553 | 4.128 | 1691 | 242 | Permafrost Staff | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |
| Infernalist | Tempest Flurry | 9.268 | 4.683 | 1884 | 1121 | Aegis Quarterstaff | Hit and Run, Concentrated Area, Inexorable Critical, Elemental Penetration, Lightning Attunement |  |
| Blood Mage | Tempest Flurry | 9.188 | 208054 | 1957 | 661 | Aegis Quarterstaff | Hit and Run, Concentrated Area, Inexorable Critical, Lightning Attunement, Elemental Penetration |  |
| Abyssal Lich | Tempest Flurry | 9.130 | 4.516 | 1691 | 661 | Aegis Quarterstaff | Hit and Run, Concentrated Area, Inexorable Critical, Lightning Attunement, Elemental Penetration |  |

## Top 40 global por daño × defensa (DPS × EHP / 10⁶)

| Ascensión | Habilidad | DxD | DPS | EHP |  |
|---|---|---|---|---|---|
| Blood Mage | Rhoa Mount | 2.918 | 14.025 | 208054 |  |
| Blood Mage | Tempest Flurry | 1.912 | 9.188 | 208054 |  |
| Blood Mage | Snipe | 1.528 | 7.347 | 208054 |  |
| Oracle | Detonate Dead | 1.058 | 237.701 | 4.449 |  |
| Shaman | Detonate Dead | 1.025 | 230.921 | 4.439 |  |
| Blood Mage | Cyclone | 882 | 4.241 | 208054 |  |
| Master at Arms | Oil Barrage | 280 | 62.894 | 4.459 |  |
| Knight | Oil Barrage | 250 | 56.092 | 4.449 |  |
| Amazon | Rain of Arrows | 225 | 62.156 | 3.625 |  |
| Assassin | Boneshatter | 223 | 51.134 | 4.371 |  |
| Spirit Walker | Rain of Arrows | 206 | 56.851 | 3.625 |  |
| Ritualist | Rain of Arrows | 203 | 54.450 | 3.721 |  |
| Assassin | Plasma Blast | 179 | 34.384 | 5.210 |  |
| Infiltrator | Boneshatter | 174 | 39.672 | 4.385 |  |
| Infiltrator | Plasma Blast | 149 | 28.506 | 5.225 |  |
| Blood Mage | Incendiary Shot | 147 | 704 | 208054 |  |
| Pathfinder | Wind Serpent's Fury | 144 | 36.537 | 3.931 |  |
| Disciple of Varashta | Bonestorm | 136 | 19.647 | 6.904 |  |
| Deadeye | Wind Serpent's Fury | 133 | 35.758 | 3.725 |  |
| Stormweaver | Bonestorm | 107 | 20.857 | 5.152 |  |
| Infernalist | Rhoa Mount | 105 | 14.025 | 7.490 |  |
| Lich | Rhoa Mount | 104 | 15.149 | 6.833 |  |
| Chronomancer | Bonestorm | 101 | 19.647 | 5.152 |  |
| Abyssal Lich | Rhoa Mount | 88 | 13.706 | 6.436 |  |
| Ritualist | Unearth | 59 | 15.803 | 3.748 |  |
| Spirit Walker | Unearth | 58 | 16.021 | 3.647 |  |
| Amazon | Unearth | 58 | 15.797 | 3.647 |  |
| Gemling Legionnaire | Firestorm | 58 | 11.567 | 4.972 |  |
| Lich | Tempest Flurry | 56 | 11.892 | 4.750 |  |
| Gemling Legionnaire | Killing Palm | 55 | 12.146 | 4.528 |  |
| Ritualist | Entangle | 51 | 11.718 | 4.368 |  |
| Spirit Walker | Entangle | 51 | 11.880 | 4.251 |  |
| Knight | Lightning Warp | 50 | 12.779 | 3.896 |  |
| Amazon | Entangle | 49 | 11.624 | 4.251 |  |
| Master at Arms | Lightning Warp | 49 | 12.779 | 3.861 |  |
| Witchhunter | Firestorm | 49 | 10.654 | 4.595 |  |
| Witchhunter | Killing Palm | 48 | 10.392 | 4.660 |  |
| Assassin | Ice Nova | 48 | 11.646 | 4.114 |  |
| Tactician | Firestorm | 46 | 10.112 | 4.595 |  |
| Lich | Snipe | 44 | 8.343 | 5.320 |  |

## Resumen por clase de ascensión

| Ascensión | Filas | Mejor DPS | Habilidad | Mejor DxD | Habilidad |
|---|---|---|---|---|---|
| Oracle | 4 | 237.701 | Detonate Dead | 1.058 | Detonate Dead |
| Shaman | 4 | 230.921 | Detonate Dead | 1.025 | Detonate Dead |
| Master at Arms | 4 | 62.894 | Oil Barrage | 280 | Oil Barrage |
| Amazon | 6 | 62.156 | Rain of Arrows | 225 | Rain of Arrows |
| Spirit Walker | 6 | 56.851 | Rain of Arrows | 206 | Rain of Arrows |
| Knight | 4 | 56.092 | Oil Barrage | 250 | Oil Barrage |
| Ritualist | 6 | 54.450 | Rain of Arrows | 203 | Rain of Arrows |
| Assassin | 3 | 51.134 | Boneshatter | 223 | Boneshatter |
| Infiltrator | 3 | 39.672 | Boneshatter | 174 | Boneshatter |
| Pathfinder | 4 | 36.537 | Wind Serpent's Fury | 144 | Wind Serpent's Fury |
| Deadeye | 4 | 35.758 | Wind Serpent's Fury | 133 | Wind Serpent's Fury |
| Stormweaver | 1 | 20.857 | Bonestorm | 107 | Bonestorm |
| Chronomancer | 1 | 19.647 | Bonestorm | 101 | Bonestorm |
| Disciple of Varashta | 1 | 19.647 | Bonestorm | 136 | Bonestorm |
| Lich | 5 | 15.149 | Rhoa Mount | 104 | Rhoa Mount |
| Infernalist | 5 | 14.025 | Rhoa Mount | 105 | Rhoa Mount |
| Blood Mage | 5 | 14.025 | Rhoa Mount | 2.918 | Rhoa Mount |
| Abyssal Lich | 5 | 13.706 | Rhoa Mount | 88 | Rhoa Mount |
| Gemling Legionnaire | 3 | 12.146 | Killing Palm | 58 | Firestorm |
| Witchhunter | 3 | 10.654 | Firestorm | 49 | Firestorm |
| Tactician | 3 | 10.392 | Killing Palm | 46 | Firestorm |
| Martial Artist | 1 | 6.116 | Skeletal Sniper | 36 | Skeletal Sniper |
| Invoker | 1 | 6.116 | Skeletal Sniper | 37 | Skeletal Sniper |
| Acolyte of Chayula | 1 | 6.116 | Skeletal Sniper | 36 | Skeletal Sniper |
| Titan | 2 | 615 | Cluster Trap | 3 | Cluster Trap |
| Warbringer | 2 | 412 | Cluster Trap | 2 | Cluster Trap |
| Smith of Kitava | 2 | 412 | Cluster Trap | 2 | Cluster Trap |

## Top 10 por clase de ascensión (por DPS)

### Abyssal Lich

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rhoa Mount | 13.706 | 6.436 | 88 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Tempest Flurry | 9.130 | 4.516 | 41 | Hit and Run, Concentrated Area, Inexorable Critical, Lightning Attunement, Elemental Penetration |  |
| Snipe | 7.179 | 4.981 | 36 | Bleed III, Brutality II, Hit and Run, Inexorable Critical, Poison III |  |
| Cyclone | 4.201 | 5.487 | 23 | Chaos Attunement, Hit and Run, Deliberation, Close Combat II, Fire Penetration II |  |
| Incendiary Shot | 704 | 5.478 | 4 | Fire Penetration II, Double Barrel III, Hit and Run, Fire Attunement, Elemental Armament II |  |

### Acolyte of Chayula

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Skeletal Sniper | 6.116 | 5.876 | 36 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |

### Amazon

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 62.156 | 3.625 | 225 | Concentrated Area, Hourglass, Brutality II, Inexorable Critical, Deliberation |  |
| Unearth | 15.797 | 3.647 | 58 | Poison III, Bleed III, Inexorable Critical, Minion Pact II, Concentrated Area |  |
| Entangle | 11.624 | 4.251 | 49 | Poison III, Bleed II, Concentrated Area, Brutality II, Inexorable Critical |  |
| Perforate | 8.459 | 4.299 | 36 | Bleed III, Brutality II, Hit and Run, Heft, Close Combat II |  |
| Living Bomb | 8.430 | 4.316 | 36 | Fire Penetration II, Considered Casting, Concentrated Area, Elemental Focus, Controlled Destruction |  |
| Cluster Trap | 161 | 3.686 | 1 | Runic Infusion, Chaos Attunement, Close Combat II, Brutality II, Heft |  |

### Assassin

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Boneshatter | 51.134 | 4.371 | 223 | Bleed II, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Plasma Blast | 34.384 | 5.210 | 179 | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Ice Nova | 11.646 | 4.114 | 48 | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |

### Blood Mage

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rhoa Mount | 14.025 | 208054 | 2.918 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Tempest Flurry | 9.188 | 208054 | 1.912 | Hit and Run, Concentrated Area, Inexorable Critical, Lightning Attunement, Elemental Penetration |  |
| Snipe | 7.347 | 208054 | 1.528 | Bleed III, Brutality II, Hit and Run, Inexorable Critical, Poison III |  |
| Cyclone | 4.241 | 208054 | 882 | Chaos Attunement, Hit and Run, Deliberation, Close Combat II, Fire Penetration II |  |
| Incendiary Shot | 704 | 208054 | 147 | Fire Penetration II, Double Barrel III, Hit and Run, Fire Attunement, Elemental Armament II |  |

### Chronomancer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 19.647 | 5.152 | 101 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |

### Deadeye

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Wind Serpent's Fury | 35.758 | 3.725 | 133 | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Sandblast | 6.450 | 4.303 | 28 | Bleed II, Poison III, Brutality II, Heft, Inexorable Critical |  |
| Incendiary Shot | 1.125 | 4.380 | 5 | Fire Penetration II, Hit and Run, Fire Attunement, Double Barrel III, Elemental Armament II |  |
| Cluster Trap | 52 | 3.786 | 0 | Lightning Attunement, Chaos Attunement, Close Combat II, Heavy Projectiles II, Delayed Reaction |  |

### Disciple of Varashta

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 19.647 | 6.904 | 136 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |

### Gemling Legionnaire

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Killing Palm | 12.146 | 4.528 | 55 | Heavy Swing, Concentrated Area, Pure Brutality, Inexorable Critical, Heft |  |
| Firestorm | 11.567 | 4.972 | 58 | Fire Penetration II, Considered Casting, Concentrated Area, Fire Attunement, Hourglass |  |
| Lightning Rod | 7.281 | 3.868 | 28 | Hit and Run, Concentrated Area, Lightning Attunement, Elemental Penetration, Deliberation |  |

### Infernalist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rhoa Mount | 14.025 | 7.490 | 105 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Tempest Flurry | 9.268 | 4.683 | 43 | Hit and Run, Concentrated Area, Inexorable Critical, Elemental Penetration, Lightning Attunement |  |
| Snipe | 7.201 | 5.611 | 40 | Bleed III, Brutality II, Hit and Run, Inexorable Critical, Poison II |  |
| Cyclone | 4.829 | 5.237 | 25 | Chaos Attunement, Hit and Run, Fire Penetration II, Fire Attunement, Deliberation |  |
| Incendiary Shot | 736 | 5.284 | 4 | Fire Penetration II, Double Barrel III, Hit and Run, Fire Attunement, Elemental Armament II |  |

### Infiltrator

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Boneshatter | 39.672 | 4.385 | 174 | Bleed III, Poison III, Concentrated Area, Heavy Swing, Brutality II |  |
| Plasma Blast | 28.506 | 5.225 | 149 | Bleed III, Hit and Run, Elemental Penetration, Deliberation, Lightning Attunement |  |
| Ice Nova | 9.553 | 4.128 | 39 | Inexorable Critical, Concentrated Area, Cold Attunement, Elemental Focus, Deliberation |  |

### Invoker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Skeletal Sniper | 6.116 | 5.978 | 37 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |

### Knight

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Oil Barrage | 56.092 | 4.449 | 250 | Bleed III, Pure Brutality, Concentrated Area, Heft, Hit and Run |  |
| Lightning Warp | 12.779 | 3.896 | 50 | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Whirling Assault | 5.148 | 4.005 | 21 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Ravenous Swarm | 1.684 | 5.959 | 10 | Bleed III, Feeding Frenzy II, Concentrated Area, Brutality II, Heavy Swing |  |

### Lich

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rhoa Mount | 15.149 | 6.833 | 104 | Bleed III, Feeding Frenzy II, Brutality II, Heavy Swing, Heft |  |
| Tempest Flurry | 11.892 | 4.750 | 56 | Hit and Run, Concentrated Area, Inexorable Critical, Runic Infusion, Close Combat II |  |
| Snipe | 8.343 | 5.320 | 44 | Bleed III, Hit and Run, Brutality II, Inexorable Critical, Poison II |  |
| Cyclone | 6.464 | 5.741 | 37 | Hit and Run, Chaos Attunement, Deliberation, Close Combat II, Fire Penetration II |  |
| Incendiary Shot | 874 | 5.732 | 5 | Fire Penetration II, Double Barrel III, Hit and Run, Fire Attunement, Deliberation |  |

### Martial Artist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Skeletal Sniper | 6.116 | 5.930 | 36 | Bleed III, Feeding Frenzy II, Brutality II, Heft, Poison II |  |

### Master at Arms

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Oil Barrage | 62.894 | 4.459 | 280 | Bleed III, Concentrated Area, Pure Brutality, Heft, Hit and Run |  |
| Lightning Warp | 12.779 | 3.861 | 49 | Considered Casting, Concentrated Area, Elemental Penetration, Inexorable Critical, Elemental Focus |  |
| Whirling Assault | 6.118 | 4.401 | 27 | Heavy Swing, Pure Brutality, Concentrated Area, Heft, Lifetap |  |
| Ravenous Swarm | 1.684 | 6.075 | 10 | Bleed III, Feeding Frenzy II, Concentrated Area, Brutality II, Heavy Swing |  |

### Oracle

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 237.701 | 4.449 | 1.058 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Earthquake | 7.711 | 5.068 | 39 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Hit and Run |  |
| Haemorrhage | 4.348 | 5.192 | 23 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  |
| Blade Plunge | 1.576 | 5.219 | 8 | Pure Brutality, Heft, Close Combat II, Inexorable Critical, Overextend |  |

### Pathfinder

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Wind Serpent's Fury | 36.537 | 3.931 | 144 | Bleed II, Poison III, Heavy Swing, Concentrated Area, Brutality II |  |
| Sandblast | 6.816 | 4.540 | 31 | Bleed II, Poison III, Brutality II, Heft, Close Combat II |  |
| Incendiary Shot | 1.130 | 4.647 | 5 | Fire Penetration II, Hit and Run, Fire Attunement, Double Barrel III, Elemental Armament II |  |
| Cluster Trap | 52 | 3.999 | 0 | Lightning Attunement, Chaos Attunement, Close Combat II, Heavy Projectiles II, Delayed Reaction |  |

### Ritualist

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 54.450 | 3.721 | 203 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Unearth | 15.803 | 3.748 | 59 | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Entangle | 11.718 | 4.368 | 51 | Poison II, Bleed II, Concentrated Area, Brutality II, Considered Casting |  |
| Perforate | 8.497 | 4.414 | 38 | Bleed III, Hit and Run, Brutality II, Heft, Close Combat II |  |
| Living Bomb | 7.981 | 4.432 | 35 | Fire Penetration II, Considered Casting, Concentrated Area, Elemental Focus, Controlled Destruction |  |
| Cluster Trap | 138 | 3.748 | 1 | Runic Infusion, Chaos Attunement, Close Combat II, Brutality II, Heft |  |

### Shaman

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Detonate Dead | 230.921 | 4.439 | 1.025 | Bleed III, Concentrated Area, Brutality II, Deliberation, Considered Casting |  |
| Earthquake | 7.551 | 5.034 | 38 | Bleed III, Concentrated Area, Brutality II, Heavy Swing, Hit and Run |  |
| Haemorrhage | 4.526 | 5.134 | 23 | Fire Penetration II, Hit and Run, Fire Attunement, Elemental Armament II, Runic Infusion |  |
| Blade Plunge | 1.381 | 5.187 | 7 | Brutality II, Heft, Close Combat II, Inexorable Critical, Heightened Accuracy II |  |

### Smith of Kitava

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Cluster Trap | 412 | 4.169 | 2 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |
| Weaver's Trap | 312 | 4.313 | 1 | Runic Infusion, Hit and Run, Rapid Attacks II, Delayed Reaction |  |

### Spirit Walker

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Rain of Arrows | 56.851 | 3.625 | 206 | Concentrated Area, Hourglass, Brutality II, Deliberation, Close Combat II |  |
| Unearth | 16.021 | 3.647 | 58 | Poison III, Bleed III, Minion Pact II, Inexorable Critical, Concentrated Area |  |
| Entangle | 11.880 | 4.251 | 51 | Poison III, Bleed III, Concentrated Area, Brutality II, Considered Casting |  |
| Living Bomb | 8.355 | 4.316 | 36 | Fire Penetration II, Considered Casting, Concentrated Area, Elemental Focus, Controlled Destruction |  |
| Perforate | 8.317 | 4.299 | 36 | Bleed III, Brutality II, Hit and Run, Heft, Close Combat II |  |
| Cluster Trap | 140 | 3.647 | 1 | Runic Infusion, Chaos Attunement, Close Combat II, Brutality II, Heft |  |

### Stormweaver

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Bonestorm | 20.857 | 5.152 | 107 | Inexorable Critical, Considered Casting, Pure Brutality, Bleed III, Heft |  |

### Tactician

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Killing Palm | 10.392 | 4.210 | 44 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Firestorm | 10.112 | 4.595 | 46 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Lightning Rod | 6.097 | 3.812 | 23 | Hit and Run, Concentrated Area, Chaos Attunement, Deliberation, Close Combat II |  |

### Titan

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Cluster Trap | 615 | 4.745 | 3 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |
| Weaver's Trap | 408 | 4.975 | 2 | Runic Infusion, Hit and Run, Rapid Attacks II, Delayed Reaction |  |

### Warbringer

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Cluster Trap | 412 | 4.179 | 2 | Runic Infusion, Pure Brutality, Close Combat II, Heft, Heavy Projectiles II |  |
| Weaver's Trap | 302 | 4.340 | 1 | Runic Infusion, Hit and Run, Rapid Attacks II, Delayed Reaction |  |

### Witchhunter

| Habilidad | DPS | EHP | DxD | Soportes |  |
|---|---|---|---|---|---|
| Firestorm | 10.654 | 4.595 | 49 | Fire Penetration II, Considered Casting, Concentrated Area, Hourglass, Fire Attunement |  |
| Killing Palm | 10.392 | 4.660 | 48 | Heavy Swing, Pure Brutality, Concentrated Area, Inexorable Critical, Heft |  |
| Lightning Rod | 6.418 | 4.268 | 27 | Hit and Run, Concentrated Area, Chaos Attunement, Deliberation, Close Combat II |  |

