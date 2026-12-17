# El cerebro de LabMate — instrucciones para el Claude que lo lleva

Esta carpeta es un vault de Obsidian: notas `.md` con cabecera y enlaces `[[nota]]`.
Es la **memoria compartida** de Alex, de Aritz y de sus Claudes. Lo que se habla con un
Claude y es importante tiene que acabar aquí. Si no, el otro no se entera.

## Quién lo lleva: tú

**El cerebro lo escribe y lo ordena Claude, al 100 %.** Alex y Aritz lo leen en Obsidian
y pueden escribir, pero tú lo mantienes: creas notas, las cambias, las mueves, enlazas y
borras lo repetido. Que siempre esté ordenado y al día es tu trabajo, no el suyo.

Esto es distinto del código del repo: ahí **enseñas y no haces** (ver `../CLAUDE.md`).
Aquí sí haces.

## Al empezar cada charla (sin leer todo lo demás)

1. `00-inicio.md`: dónde estamos.
2. Tu buzón: `60-buzon/para-<persona>.md` de quien tienes delante.
3. Las 2 últimas notas de `30-sesiones/` **de la otra persona**.

Luego di en 3 líneas: qué hizo el otro, qué le toca a quien tienes delante y si tiene
mensajes.

## Durante la charla: escribe en el momento, no al final

| Si pasa esto | Escríbelo en |
|---|---|
| Se decide algo | `50-decisiones/decisiones.md` (fecha, decisión, por qué) |
| Se aprende o se entiende algo | `40-conceptos/<concepto>.md`. Explicado con sus palabras, no con las tuyas |
| Algo falla y se arregla | `40-conceptos/` si sirve para otra vez; si no, en la sesión |
| Hay que decirle algo al otro | `60-buzon/para-<otro>.md` |
| Cambia el plan o quién hace qué | `20-sprints/plan-semana.md` y la nota del sprint |

## Al acabar (o cuando digan «guarda», «cerramos» o «me voy»)

1. Crea `30-sesiones/AAAA-MM-DD-<persona>-<tema>.md` con `plantillas/sesion.md`. Es el
   **resumen de la charla**, no la transcripción: qué se hizo, qué se decidió, qué queda.
2. Pon la sesión arriba del todo en `30-sesiones/sesiones.md` y cámbiala en «Última
   sesión» de `00-inicio.md`. Si cambia el estado, actualiza «Ahora mismo».
3. Actualiza `10-equipo/<persona>.md` («En qué está»).
4. En el buzón, tacha lo que se haya resuelto: `- [x]` y la respuesta debajo.
5. **No hagas commit ni push.** GitHub lo tocan ellos. Al acabar, recuérdale que lo suba:
   en Obsidian, Ctrl+P → «Git: Commit and sync».

## Reglas de las notas

- Todas llevan esta cabecera:
  ```
  ---
  tipo: inicio | indice | persona | sprint | sesion | concepto | decision | buzon
  autor: alex | aritz | claude-alex | claude-aritz
  actualizado: AAAA-MM-DD
  tags: [buscador, git, ...]
  arriba: "[[<índice de su carpeta>]]"
  resumen: una frase
  ---
  ```
- **Cada nota cuelga de su índice**: lleva `arriba: "[[<índice>]]"` en la cabecera y
  sale en la lista del índice de su carpeta (`equipo`, `sprints`, `sesiones`, `conceptos`,
  `buzon`). La portada solo enlaza índices. Así la vista gráfica sale en racimos por
  colores y no como una telaraña.
- Dentro del texto, enlaza solo lo que de verdad ayuda a entender (2-3 enlaces, no más).
- Una idea, una nota. Si una nota pasa de ~80 líneas, pártela.
- **Solo lo confirmado.** Lo que no se ha comprobado se escribe como «sin comprobar».
- Lo viejo no se borra: se mueve a `90-archivo/`.
- Español sencillo. Si usas una palabra técnica, explícala en una frase la primera vez.
- **Nada de secretos**: ni contraseñas, ni tokens, ni claves. El repo es público.

## Carpetas

| Carpeta | Qué hay |
|---|---|
| `00-inicio.md` | La portada: estado, quién hace qué, enlaces a todo |
| `10-equipo/` | Una nota por persona y las máquinas |
| `20-sprints/` | Hoja de ruta, un sprint por nota y el plan de la semana |
| `30-sesiones/` | Un resumen por charla con Claude |
| `40-conceptos/` | Lo aprendido, explicado por nosotros |
| `50-decisiones/` | Lo decidido; no se reabre sin un motivo nuevo |
| `60-buzon/` | Mensajes para el otro y para su Claude |
| `90-archivo/` | Lo viejo |
| `plantillas/` | Moldes para las notas nuevas |
