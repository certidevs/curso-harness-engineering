#!/bin/sh
# Hace la misma pregunta de solo lectura a cada arnés instalado y guarda cada respuesta en un fichero.
#
# Uso, desde la raíz de una copia de la plantilla:
#   sh "$CURSO/01-del-modelo-al-agente/05-claude-code-codex-opencode-y-pi/preguntar-a-los-cuatro.sh" [carpeta-de-salida]
#
# Cada arnés arranca con sus opciones de solo lectura: Claude Code con las herramientas Read, Grep y Glob,
# Codex con el sandbox read-only, OpenCode con el agente plan (sin edición) y Pi con la herramienta read.
pregunta='Lee package.json y dime qué comando ejecuta las pruebas. No modifiques archivos.'
salida=${1:-/tmp/respuestas-arneses}
mkdir -p "$salida"
[ -f package.json ] || { echo "Ejecuta el script en la raíz de tu copia de tareas." >&2; exit 1; }

preguntar() {
  nombre=$1
  shift
  if ! command -v "$nombre" >/dev/null 2>&1; then
    echo "$nombre: no instalado, lo salto"
    return
  fi
  echo "$nombre: preguntando..."
  if "$@" > "$salida/$nombre.txt" 2> "$salida/$nombre.err"; then
    echo "$nombre: respuesta en $salida/$nombre.txt"
  else
    echo "$nombre: ha fallado; revisa $salida/$nombre.err"
  fi
}

preguntar claude claude -p "$pregunta" --tools "Read,Grep,Glob"
preguntar codex codex exec --sandbox read-only "$pregunta"
preguntar opencode opencode run --agent plan "$pregunta"
preguntar pi pi -p --tools read "$pregunta"

echo
echo "Comprueba que no ha cambiado nada en tu copia:"
git status --short 2>/dev/null || echo "(la carpeta no es un repositorio Git)"
