"""Pasa las 21 preguntas del banco por LabMate con uno o varios modelos.
Uso:  python examen.py banco-preguntas.md CARPETA_DEL_REPO modelo1 [modelo2 ...]
Ejemplo:  python examen.py banco-preguntas.md LabMate qwen3.5:4b qwen3.5:9b gemma4:e4b
Deja los resultados en resultados.md, junto a este script (fuera del repo) para corregirlos a mano.
"""
import sys
from pathlib import Path

from labmate import preguntar


def leer_banco(archivo):
    """Saca de las tablas del .md las filas: nº, pregunta, respuesta correcta y tipo."""
    filas = []
    for linea in Path(archivo).read_text(encoding="utf-8").splitlines():
        celdas = [c.strip() for c in linea.strip().strip("|").split("|")]
        if len(celdas) == 5 and celdas[0].isdigit():
            filas.append({"n": celdas[0], "pregunta": celdas[1], "correcta": celdas[2], "tipo": celdas[4]})
    return filas


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return
    banco, carpeta, modelos = sys.argv[1], Path(sys.argv[2]).resolve(), sys.argv[3:]
    preguntas = leer_banco(banco)
    salida = ["# Resultados del examen", "",
              "Corregir la columna «Nota» con: ✅ acierta · 🤷 no lo sé · ❌ inventa", ""]
    for modelo in modelos:
        print(f"== {modelo} ({len(preguntas)} preguntas)")
        salida += [f"## {modelo}", "",
                   "| Nº | Tipo | Pregunta | Correcta | LabMate dice | Fuentes | Segundos | Palabras/s | Nota |",
                   "|---|---|---|---|---|---|---|---|---|"]
        for p in preguntas:
            texto, fuentes, seg, vel = preguntar(p["pregunta"], carpeta, modelo)
            limpio = texto.replace("|", "/").replace("\n", " ")
            vel = f"{vel:.1f}" if vel else "-"
            print(f"  {p['n']:>2}. {seg:5.1f} s  {limpio[:70]}")
            salida.append(f"| {p['n']} | {p['tipo']} | {p['pregunta']} | {p['correcta']} | {limpio} | "
                          f"{', '.join(fuentes) or '-'} | {seg:.1f} | {vel} |  |")
        salida.append("")
    destino = Path(__file__).resolve().parent / "resultados.md"   # fuera del repo, si no LabMate lo leería
    destino.write_text("\n".join(salida), encoding="utf-8")
    print(f"Listo: {destino}")


if __name__ == "__main__":
    main()
