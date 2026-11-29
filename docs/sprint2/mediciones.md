| qwen3.5:4b | Oscar | 13.84 (*) | 30.52 | 6.2 GB | 38%/62% CPU/GPU | ~17 GB (15 GB en uso) | pendiente |
## Notas de Oscar
PC: i7-12700H, 32 GB DDR5-4800, RTX 3060 Laptop (6 GB VRAM).

- Comando: ollama run qwen3.5:4b --verbose "Explica en tres líneas qué es una relación recursiva." --think=false
- --think=false funciona (el modelo responde sin ponerse a pensar).
- (*) La lectura no es representativa: el prompt era muy corto (24 tokens, 18 en caché). Con los fragmentos de LabMate (~1300 tokens) será otro dato.
- Ocupa 6.2 GB, más de los ~3 GB esperados. Probablemente por el contexto de 65536 tokens. Por eso no cabe entero en los 6 GB de VRAM y se reparte 38% CPU / 62% GPU.
- Durante la respuesta, la CPU llegó a ~70%.
- Solo he medido este modelo (problemas de descarga: Cloudflare/LaLiga). Faltan qwen3.5:9b y gemma4:e4b.