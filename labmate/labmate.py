"""LabMate v0 · Pregunta a la carpeta de un proyecto.
Responde con la fuente (archivo:líneas) o dice "No lo sé".
Uso:  python labmate.py "tu pregunta" [carpeta]
"""
import re
import sys
import time
from pathlib import Path

import ollama  # pip install ollama  (y la aplicación de Ollama abierta)

MODELO = "qwen3.5:4b"   # cambiadlo por el que gane en el banco de pruebas
EXTENSIONES = {".md", ".txt", ".py", ".tex", ".sql", ".yml", ".yaml", ".json", ".toml"}
NUNCA = {".env", ".git", "sprint2", ".venv", "venv", "node_modules", "__pycache__", "resultados.md"}  # no se abren nunca (sprint2 = ahí están las respuestas del examen)
LINEAS_POR_TROZO = 40
MINIMO = 2   # palabras de la pregunta que tiene que tener un trozo para tenerlo en cuenta
VACIAS = {"que", "qué", "quien", "quién", "como", "cómo", "cual", "cuál", "donde", "dónde",
          "cuando", "cuándo", "los", "las", "del", "por", "para", "con", "una", "uno", "este",
          "esta", "hay", "son", "está", "sobre", "más", "pero", "nos", "sus", "tiene"}


def palabras(texto):
    """Las palabras de más de 2 letras, en minúsculas, sin las que no dicen nada."""
    return {p for p in re.findall(r"\w+", texto.lower()) if len(p) > 2 and p not in VACIAS}


def trozos(carpeta):
    """Recorre la carpeta y devuelve cada archivo de texto en trozos de 40 líneas."""
    for ruta in sorted(carpeta.rglob("*")):
        relativa = ruta.relative_to(carpeta)
        if any(parte in NUNCA for parte in relativa.parts):
            continue                      # sensibles y carpetas que no son del proyecto
        if not ruta.is_file() or ruta.suffix.lower() not in EXTENSIONES:
            continue
        lineas = ruta.read_text(encoding="utf-8", errors="ignore").splitlines()
        for i in range(0, len(lineas), LINEAS_POR_TROZO):
            fin = min(i + LINEAS_POR_TROZO, len(lineas))
            yield {"fuente": f"{relativa.as_posix()}:{i + 1}-{fin}",
                   "texto": "\n".join(lineas[i:fin])}


def buscar(carpeta, pregunta, cuantos=3):
    """Puntúa cada trozo por cuántas palabras de la pregunta contiene y se queda los mejores."""
    buscadas = palabras(pregunta)
    puntuados = []
    for trozo in trozos(carpeta):
        puntos = len(buscadas & palabras(trozo["texto"]))
        if puntos >= MINIMO:
            puntuados.append((puntos, trozo))
    puntuados.sort(key=lambda par: par[0], reverse=True)
    return [trozo for _, trozo in puntuados[:cuantos]]


INSTRUCCIONES = """Eres LabMate. Respondes SOLO con lo que dicen los fragmentos.
1. Si la respuesta no está en los fragmentos, contesta exactamente: NO LO SÉ
2. Detrás de cada dato pon su fuente entre corchetes, por ejemplo [docs/roles.md:1-40].
3. Responde corto y en español. No añadas nada que no esté escrito."""


def preguntar(pregunta, carpeta, modelo=MODELO):
    """Hace una pregunta y devuelve (respuesta, fuentes, segundos, palabras_por_segundo)."""
    inicio = time.time()
    encontrados = buscar(carpeta, pregunta)
    if not encontrados:                   # LA PUERTA: sin nada que leer, ni se pregunta al modelo
        return "No lo sé: no encuentro nada sobre eso en este proyecto.", [], time.time() - inicio, None

    fragmentos = "\n\n".join(f"[{t['fuente']}]\n{t['texto']}" for t in encontrados)
    respuesta = ollama.chat(
        model=modelo,
        messages=[{"role": "system", "content": INSTRUCCIONES},
                  {"role": "user", "content": f"FRAGMENTOS:\n{fragmentos}\n\nPREGUNTA: {pregunta}"}],
        options={"temperature": 0},       # 0 = siempre la respuesta más probable, sin inventiva
    )
    texto = re.sub(r"<think>.*?</think>", "", respuesta.message.content, flags=re.S).strip()
    # Velocidad escribiendo: piezas (tokens) generadas por segundo, lo da Ollama
    piezas, ns = getattr(respuesta, "eval_count", None), getattr(respuesta, "eval_duration", None)
    velocidad = piezas / (ns / 1e9) if piezas and ns else None
    return texto, [t["fuente"] for t in encontrados], time.time() - inicio, velocidad


def main():
    if len(sys.argv) < 2:
        print('Uso: python labmate.py "tu pregunta" [carpeta]')
        return
    pregunta = sys.argv[1]
    carpeta = Path(sys.argv[2] if len(sys.argv) > 2 else ".").resolve()
    texto, fuentes, segundos, _ = preguntar(pregunta, carpeta)
    print(texto)
    if fuentes:
        print("\nFragmentos consultados:", ", ".join(fuentes))
    print(f"({segundos:.1f} s con {MODELO})")


if __name__ == "__main__":
    main()
