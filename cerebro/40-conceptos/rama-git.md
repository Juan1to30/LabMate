---
tipo: concepto
autor: alex
actualizado: 2026-12-15
tags: [git, github]
arriba: "[[conceptos]]"
resumen: Una rama es una copia de trabajo aparte; se junta con main mediante un PR revisado.
---

# Rama (git)

Una rama es una línea de trabajo aparte. Puedes romper cosas en ella sin tocar `main`.
Cuando funciona, abres un **PR** (pull request: «petición para juntar») y el otro lo revisa.

```
git switch -c alex/buscador   # crear la rama y pasar a ella
git add . && git commit -m "buscador: primera versión"
git push -u origin alex/buscador
```

Ver también: [[decisiones]] (por qué una rama por tarea).
