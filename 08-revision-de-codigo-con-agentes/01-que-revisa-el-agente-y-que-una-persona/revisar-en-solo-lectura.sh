#!/bin/sh
# Guarda los cambios pendientes en .revision/diff.txt y pide una revisión de solo lectura.
# El revisor solo tiene herramientas de lectura: no puede editar ni ejecutar órdenes.
#
# Uso, desde la raíz de tu copia de tareas:
#   sh "$CURSO/08-revision-de-codigo-con-agentes/01-que-revisa-el-agente-y-que-una-persona/revisar-en-solo-lectura.sh" [pi|claude|codex]
set -e
arnes=${1:-pi}
git rev-parse --show-toplevel >/dev/null
command -v "$arnes" >/dev/null 2>&1 || { echo "No encuentro $arnes en el PATH." >&2; exit 1; }

mkdir -p .revision
git diff > .revision/diff.txt
if [ ! -s .revision/diff.txt ]; then
  echo "No hay cambios sin confirmar que revisar." >&2
  exit 1
fi
grep -q '^\.revision/' .gitignore 2>/dev/null || echo "Aviso: añade .revision/ a .gitignore para no confirmar las instantáneas."
git diff --stat

peticion='Revisa en solo lectura el cambio de .revision/diff.txt junto con los ficheros que modifica. Devuelve como mucho tres hallazgos, cada uno con fichero, línea y consecuencia para quien usa la CLI. Indica qué no has podido comprobar.'

case "$arnes" in
  pi) pi -p --tools read "$peticion" ;;
  claude) claude -p "$peticion" --tools "Read,Grep,Glob" ;;
  codex) codex exec --sandbox read-only "$peticion" ;;
  *) echo "Arnés no admitido: $arnes (usa pi, claude o codex)" >&2; exit 1 ;;
esac
