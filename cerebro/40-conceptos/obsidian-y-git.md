---
tipo: concepto
autor: alex
actualizado: 2026-12-16
tags: [obsidian, git, setup]
arriba: "[[conceptos]]"
resumen: Cómo abrir este cerebro en Obsidian. Vive en la carpeta cerebro/ del repo LabMate.
---

# Este cerebro en tu Obsidian

Las notas están en la carpeta `cerebro/` del repo `Juan1to30/LabMate`. Se bajan y se
suben igual que el código: con git.

## Una sola vez

1. Instala **Git** (https://git-scm.com) y **Obsidian** (https://obsidian.md).
2. Si aún no tienes el repo en tu portátil:
   `git clone https://github.com/Juan1to30/LabMate.git`
3. Obsidian → **Abrir carpeta como bóveda** → elige la carpeta `LabMate/cerebro` (solo las notas; el código no se ve).
   Las notas están en `cerebro/`. Empieza por `00-inicio`.
4. Ajustes → Complementos de la comunidad → activa y busca **Git** (de Vinzent) → Instalar → Activar.
   En sus opciones: «Pull on startup» encendido, «Auto pull interval» 10 y
   «Auto commit-and-sync interval» **0**.

¿Por qué el commit no es automático? Porque este repo también tiene código. Si se guarda
solo cada 10 minutos, se subiría código a medias. Las notas las guardas tú cuando acabas.

## Cada día

- Al abrir Obsidian ya se baja solo lo del otro (pull).
- Al acabar: Ctrl+P → **Git: Commit and sync**. Sube lo tuyo a tu rama.
- Sin plugin, lo mismo a mano: `git pull`, y al acabar `git add cerebro`,
  `git commit -m "diario aritz"` y `git push`.

Las notas entran en tu rama y llegan a `main` con el PR, junto al código.
Cada uno escribe su diario en su propio fichero (`diario/AAAA-MM-DD-nombre.md`), así no
os pisáis. Si los dos tocáis `plan.md` o `dudas.md` a la vez, git os avisa al juntar.

## Colores de la vista gráfica (Ctrl+G)

En el grafo, ⚙️ → Grupos → «Nuevo grupo» con `path:30-sesiones`, y lo mismo con cada
carpeta. Así se ve de un vistazo qué es sesión, qué es concepto y qué es decisión.
