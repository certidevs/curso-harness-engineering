#!/bin/sh
# Lanza Pi sin interfaz con solo la herramienta read, guarda la traza JSON y muestra
# el contenido de cada turno (sin el razonamiento) y su uso de tokens.
#
# Uso, desde la raíz de una copia de la plantilla:
#   sh "$CURSO/01-del-modelo-al-agente/02-modelos-de-lenguaje/traza-pi.sh" [fichero-de-traza]
set -e
command -v pi >/dev/null 2>&1 || { echo "No encuentro pi. Instálalo: https://pi.dev" >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "No encuentro jq. Instálalo con tu gestor de paquetes." >&2; exit 1; }
[ -f package.json ] || { echo "Ejecuta el script en la raíz de tu copia de tareas." >&2; exit 1; }

traza=${1:-traza.jsonl}
pi -p --mode json --tools read 'Lee package.json y dime qué comando ejecuta las pruebas.' < /dev/null > "$traza"

echo "Contenido de cada turno:"
jq -c 'select(.type == "turn_end") | .message.content[] | select(.type != "thinking")' "$traza"
echo
echo "Uso de cada turno:"
jq -c 'select(.type == "turn_end") | .message.usage | {input, output, cacheRead, totalTokens}' "$traza"
echo
echo "Traza guardada en $traza. Revísala antes de compartirla: incluye rutas de tu equipo."
