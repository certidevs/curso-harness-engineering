#!/bin/sh
# Revisión local de los cambios pendientes, igual que la del workflow de CI:
# Codex en solo lectura con docs/revision.md. El informe queda en .revision/informe.txt.
#
# Uso: sh scripts/revisar-cambio.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p .revision
git diff > .revision/cambio.diff
if [ ! -s .revision/cambio.diff ]; then
  echo "No hay cambios pendientes que revisar." >&2
  exit 1
fi
codex exec --sandbox read-only -o .revision/informe.txt \
  "Lee .revision/cambio.diff y docs/revision.md. Señala hallazgos con fichero y motivo, o indica que no encuentras ninguno. No edites archivos. Usa rutas relativas y no incluyas enlaces." \
  2> .revision/codex.log
cat .revision/informe.txt
