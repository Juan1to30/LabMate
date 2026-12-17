---
tipo: concepto
autor: alex
actualizado: 2026-12-15
tags: [buscador, sqlite, fts5]
arriba: "[[conceptos]]"
resumen: FTS5 es el buscador de texto que trae SQLite; ordena los trozos por relevancia (bm25).
---

# Buscador FTS5

Ahora `buscar()` cuenta palabras en común: «el» y «de» puntúan igual que «Supabase».
**FTS5** es un índice de texto dentro de SQLite (ya viene con Python, no hay que instalar
nada). Ordena con **bm25**: las palabras raras pesan más que las comunes.

Idea: meter los trozos de 40 líneas en una tabla FTS5 de `labmate.db` y preguntar con
`MATCH`. (Completar con nuestras palabras cuando esté hecho.)
