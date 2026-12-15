#!/usr/bin/env python3
"""Cuenta las palabras y los tokens de un fichero con un tokenizador de OpenAI.

Uso:
    python3 contar-tokens.py AGENTS.md
    python3 contar-tokens.py AGENTS.md cl100k_base

La cifra corresponde a la codificación elegida (o200k_base por defecto), no a todos los modelos:
cada proveedor tiene su tokenizador. Tampoco es el consumo de una sesión, que suma instrucciones
del sistema, definiciones de herramientas, historial y resultados de órdenes.
"""
import pathlib
import sys

try:
    import tiktoken
except ImportError:
    sys.exit(
        "Falta tiktoken. Instálalo en un entorno virtual:\n"
        "  python3 -m venv .venv-tokens && .venv-tokens/bin/pip install tiktoken\n"
        "y ejecuta el script con .venv-tokens/bin/python."
    )

if len(sys.argv) < 2:
    sys.exit(__doc__)

ruta = pathlib.Path(sys.argv[1])
codificacion = sys.argv[2] if len(sys.argv) > 2 else "o200k_base"
texto = ruta.read_text(encoding="utf-8")
tokens = tiktoken.get_encoding(codificacion).encode(texto)
print(f"{ruta}: {len(texto.split())} palabras, {len(tokens)} tokens con {codificacion}")
