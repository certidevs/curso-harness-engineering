#!/bin/sh
# Retira un worktree creado con crear-worktree.sh. Se niega si tiene cambios sin confirmar,
# y borra la rama solo si ya está integrada en la rama actual.
#
# Uso, desde la raíz del repositorio principal:
#   sh "$CURSO/07-tareas-largas-y-en-paralelo/02-git-worktrees/retirar-worktree.sh" buscar
set -e
nombre=${1:?Indica el nombre de la tarea, por ejemplo: buscar}
raiz=$(git rev-parse --show-toplevel)
destino="$(dirname "$raiz")/$(basename "$raiz")-$nombre"

[ -d "$destino" ] || { echo "No existe $destino" >&2; exit 1; }

if [ -n "$(git -C "$destino" status --porcelain --untracked-files=normal | grep -v -E ' tareas\.json$')" ]; then
  echo "La copia tiene cambios sin confirmar:" >&2
  git -C "$destino" status --short >&2
  echo "Confírmalos o descártalos antes de retirarla." >&2
  exit 1
fi

rm -f "$destino/tareas.json"
rm -rf "$destino/node_modules"
git -C "$raiz" worktree remove "$destino"

if git -C "$raiz" branch --merged | grep -q -E "^[ *]+$nombre\$"; then
  git -C "$raiz" branch -d "$nombre"
else
  echo "La rama $nombre no está integrada en la rama actual: la conservo."
fi
git -C "$raiz" worktree list
