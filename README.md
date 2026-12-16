# 🧪 LabMate

**Tu propia IA local: vive en tu ordenador, conoce tu proyecto y te dice de dónde saca cada respuesta.**

LabMate lee los archivos de una carpeta o de un repositorio y responde preguntas sobre ellos.
Cada respuesta va con su fuente (`archivo:líneas`), para que puedas comprobarla.
Y si la respuesta no está en los archivos, no se la inventa: dice **«no lo sé»**.

El modelo funciona en tu propio PC con [Ollama](https://ollama.com): sin enviar tus archivos a internet.

---

## ⚙️ Cómo funciona

1. **Busca** en tus archivos los trozos que tienen que ver con la pregunta.
2. **Se los pasa** a un modelo de IA pequeño que corre en tu PC.
3. **Responde** citando el archivo y las líneas, o dice «no lo sé».

## 🚀 Probarlo

```bash
pip install ollama
python labmate/labmate.py "tu pregunta" carpeta-del-proyecto
```

Para medir qué tal lo hace, `examen.py` le pasa un banco de preguntas y guarda los resultados:

```bash
python labmate/examen.py docs/sprint2/banco-preguntas.md . qwen3.5:4b
```

## 📁 Qué hay en el repo

| Carpeta | Qué contiene |
|---|---|
| `labmate/` | El programa (`labmate.py`) y el examen (`examen.py`) |
| `docs/sprint2/` | Banco de preguntas, fichas de los modelos, mediciones y capturas |
| `docs/memoria/` | La memoria del proyecto |
| `docs/` | Roles del equipo, tecnologías y explicación de la idea |
| `base-de-datos/` | Diseño de la base de datos: esquema, datos, consultas y pruebas |

## 👥 Equipo

| | |
|---|---|
| **Alex** | ASIX |
| **Aritz** | ASIX |

Proyecto de 1.º de ASIX.
