# Tier lists de la 1.0: qué tienen en común las builds fuertes

Recopilado el 19-12-2026. **Ojo:** casi todas se escribieron antes o justo al salir la 1.0, sin haberla jugado,
apoyándose en notas del parche, vídeos de desarrolladores y la liga de evento Forbidden Rites. Son hipótesis, no datos.

## Fuentes
| Fuente | Tipo | Fiabilidad |
|---|---|---|
| MetaRoad (media de 5 tier lists, vía everythingedinburgh.com, 12-12) | consenso | media-alta |
| aoeah.com (starter + endgame, numerado) | notas del parche + Forbidden Rites | media |
| keengamer.com (por clase) | opinión | media |
| mtmmo.com | escrita antes del lanzamiento, con incoherencias | baja |
| Mobalytics tier list oficial | **sigue en la 0.5** | solo histórica |
| Ranking oficial GGG top 1000 (17-12, vía gamertagmythras.com) | uso real | alta para popularidad, nula para fuerza |
| Maxroll | bloqueada para lectura automática | pendiente |

## Consenso por clase de ascensión (MetaRoad)
- S: Infiltrator, Tactician, Acolyte of Chayula, Martial Artist, Gemling Legionnaire, Pathfinder
- A: Master at Arms, Titan, Warbringer, Deadeye, Amazon, Spirit Walker, Lich, Infernalist, Oracle
- B: Assassin, Shaman, Disciple of Varashta, Stormweaver
- C: Witchhunter, Knight, Smith of Kitava, Chronomancer, Invoker, Ritualist
- D: Blood Mage

## Denominadores comunes (por qué son fuertes)
1. **No dependen del crítico.** La 1.0 quitó crítico del árbol. Las de arriba escalan por otra vía:
   ailments (veneno, ignite, bleed reforzados), caos/DoT (Essence Drain + Contagion, Decay) o congelar.
2. **Congelar como multiplicador de daño.** Freezing/Concussive Trap (Infiltrator), Ice Shot + Snipe que
   consume la congelación varias veces (Deadeye), Frostburst Rounds con shatter (Mercenary).
3. **Multiplicar usos de cooldown.** Infiltrator: usos extra de trampa, Expert Planning (~65% de reducción
   total de enfriamiento), Shroud se reinicia al matar. Disciple: órdenes de minions con menos enfriamiento y
   Malediction que escala con la recuperación de enfriamiento.
4. **Tótems baratos o gratis.** Warbringer (Shockwave Totem mucho más barato), Oracle (Spell Totem con
   bonus doble), Tactician (tótem extra), Druida oso con tótems. Aparece en muchas clases de ascensión distintas.
5. **Romper armadura / impale como "segundo golpe".** Infiltrator (extraer impale, Electrocution dobla el
   pago), Warbringer (Armour Break + Armour Explosion), Molten Blast (el ignite rompe armadura).
6. **Automatización y cero tiempo muerto.** Recarga de ballesta en segundo plano, Cast on Elemental Ailment
   → Comet, Fire Spell on Hit + Detonate Dead, trampas Dart que se disparan solas, Caltrops al esquivar.
7. **Propagación.** Contagion, Wildfire extendiendo el ignite.
8. **Escalar gemas y atributos.** Gemling domina el endgame con varias habilidades distintas
   (Flameblast, Incendiary Shot, Molten Blast, Glacial Bolt). Acumular fuerza aparece en Molten Blast y
   en Martial Artist.
9. **Dos sets de armas**: uno para mapear y otro para jefes (Cyclone + World Cutter).
10. **Poco dependientes de únicos caros** (según keengamer, ninguna clase S los necesita).

## Discrepancias interesantes (posibles builds infravaloradas)
- **Ritualist:** C/D en las tier lists, pero **la más usada** del top 1000 (17,9%). O hay algo fuerte que las
  tier lists no ven, o se usa por otro motivo (apoyo, curiosidad). → Prioridad para investigar.
- **Stormweaver:** desde top 10 hasta "víctima del parche" según la fuente.
- **Warbringer:** de S (aoeah) a C (mtmmo).
- **Acolyte of Chayula:** S en consenso, B en mtmmo.
- **Gemling:** se desplomó en el ranking (24,3% → 5,0% en 4 días); tier lists aún la ponen en S.

## Cómo lo usa el optimizador
- **Semillas:** las builds S/A citadas arrancan la población del algoritmo genético en su clase de ascensión.
- **Trasplante de mecánicas:** cada patrón (1–9) se prueba en **todas** las clases de ascensión, no solo
  donde lo juega la gente. Ejemplos de hipótesis a calcular, no afirmaciones:
  congelar + consumir en clases de ascensión con muchos proyectiles; tótems en Gemling o Titan;
  propagación de caos/veneno en Pathfinder o Assassin; multiplicar cooldowns con habilidades no-trampa.
- **Sinergias por pares:** cada patrón define familias de nodos/únicos/gemas que se cruzan entre sí en la
  fase de caza de sinergias.
