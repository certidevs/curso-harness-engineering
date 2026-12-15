#!/bin/sh
# Revisión de la rama actual contra main con un agente de solo lectura (Claude Code).
# Guarda el diff en .revision/diff.txt y el informe en .revision/informe.md.
#
# Uso: sh scripts/revisar-rama.sh [rama-base]
set -e
cd "$(dirname "$0")/.."
base=${1:-main}
mkdir -p .revision
git diff "$base...HEAD" > .revision/diff.txt
git diff >> .revision/diff.txt
if [ ! -s .revision/diff.txt ]; then
  echo "No hay cambios respecto a $base." >&2
  exit 1
fi
claude -p "Revisa el diff de .revision/diff.txt usando la lista de docs/revision.md. Para cada hallazgo: fichero, línea, regla que se rompe, severidad y cómo reproducirlo. Si no hay hallazgos, dilo. No modifiques ningún fichero." \
  --tools "Read,Grep,Glob" > .revision/informe.md
cat .revision/informe.md
