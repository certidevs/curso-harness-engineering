#!/bin/sh
# Lanza una tarea de solo lectura sin interfaz y en segundo plano, con cualquiera de los cuatro arneses.
# La salida queda en un fichero de registro y el proceso sigue aunque cierres la terminal (nohup).
#
# Uso, desde la raíz de una copia de tareas:
#   sh "$CURSO/07-tareas-largas-y-en-paralelo/03-segundo-plano-y-nube/lanzar-en-segundo-plano.sh" claude|codex|opencode|pi
set -e
arnes=${1:?Indica el arnés: claude, codex, opencode o pi}
[ -f package.json ] || { echo "Ejecuta el script en la raíz de tu copia de tareas." >&2; exit 1; }
command -v "$arnes" >/dev/null 2>&1 || { echo "No encuentro $arnes en el PATH." >&2; exit 1; }

peticion='Revisa la especificación de filtrar en docs/especificacion-filtrar.md, propón un plan y ejecuta npm test. Resume el resultado sin editar archivos.'
registro="tarea-de-fondo-$arnes.log"

case "$arnes" in
  claude) set -- claude -p "$peticion" --tools "Read,Grep,Glob,Bash" --allowedTools "Bash(npm test)" ;;
  codex) set -- codex exec --sandbox read-only "$peticion" ;;
  opencode) set -- opencode run --agent plan "$peticion" ;;
  pi) set -- pi -p --tools read,grep,find,ls "$peticion" ;;
  *) echo "Arnés no reconocido: $arnes" >&2; exit 1 ;;
esac

nohup "$@" < /dev/null > "$registro" 2>&1 &
pid=$!
echo "$pid" > "tarea-de-fondo-$arnes.pid"
echo "Tarea lanzada con $arnes (proceso $pid)."
echo "Sigue la salida:      tail -f $registro"
echo "Comprueba si sigue:   kill -0 $pid && echo en marcha || echo terminada"
echo "Detenla:              kill $pid"
echo "Al terminar, revisa:  git status --short"
