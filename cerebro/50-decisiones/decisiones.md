---
tipo: decision
autor: alex
actualizado: 2026-12-16
tags: [decisiones]
arriba: "[[00-inicio]]"
resumen: Lo decidido por el equipo. No se reabre sin un motivo nuevo.
---

# Decisiones

| Fecha | Decisión | Por qué |
|---|---|---|
| 01-dic | Oscar fuera; quedan Alex y Aritz | Dejó el grupo. Su trabajo del S2 se queda en el repo |
| 14-dic | Primero el buscador, luego el modelo | 7/21 fallan porque no se encuentra el trozo, no por el modelo |
| 14-dic | Una rama por tarea: `alex/…`, `aritz/…` | Una rama por persona se aleja de main y juntarla es un infierno |
| 14-dic | Python, no Rust (de momento) | Aprender Rust + IA + git a la vez es demasiado |
| 14-dic | Meta: 6 GB de RAM libres y sin gráfica | 4B cuantizado (~3,3 GB) cabe con el buscador; 4 GB es reto extra |
| 15-dic | Cada uno con su cuenta de Claude | Las cuentas no se comparten |
| 16-dic | El cerebro pasa a la carpeta `cerebro/` del repo de GitHub | Un solo sitio para todo: se baja con `git pull` como el código |
| 16-dic | El cerebro lo lleva Claude al 100 % (ver `cerebro/CLAUDE.md`) | Que lo importante de cada charla llegue al otro sin depender de acordarse |
| 16-dic | Aritz ya no usa el servidor; trabaja en su portátil | Con el repo y su Claude le basta; menos cosas que mantener |

## Pendiente de decidir (los dos)
- Base de datos local SQLite (`labmate.db`) en vez de Supabase. Supabase quedaría como
  el diseño del S2.
