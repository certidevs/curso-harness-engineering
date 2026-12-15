#!/bin/sh
# Graba una vuelta del bucle del agente con Pi: una petición, una lectura y una respuesta.
# Solo habilita la herramienta read; no es un aislamiento del sistema.
#
# Uso, desde la raíz de una copia de la plantilla:
#   sh "$CURSO/01-del-modelo-al-agente/03-el-bucle-del-agente/grabar-traza.sh" [fichero-de-traza]
set -e
command -v pi >/dev/null 2>&1 || { echo "No encuentro pi. Instálalo: https://pi.dev" >&2; exit 1; }
[ -f package.json ] || { echo "Ejecuta el script en la raíz de tu copia de tareas." >&2; exit 1; }

traza=${1:-traza.jsonl}
pi -p --mode json --tools read 'Lee package.json y dime qué comando ejecuta las pruebas.' < /dev/null > "$traza"
echo "Traza guardada en $traza"
sh "$(dirname "$0")/leer-traza.sh" "$traza"
