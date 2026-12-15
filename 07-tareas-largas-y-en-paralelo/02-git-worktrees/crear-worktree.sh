#!/bin/sh
# Crea un worktree hermano del repositorio con una rama nueva y prepara sus dependencias.
#
# Uso, desde la raíz del repositorio:
#   sh "$CURSO/07-tareas-largas-y-en-paralelo/02-git-worktrees/crear-worktree.sh" buscar
# Resultado: la carpeta ../<repositorio>-buscar con la rama buscar, creada desde la rama actual.
set -e
nombre=${1:?Indica el nombre de la tarea, por ejemplo: buscar}
raiz=$(git rev-parse --show-toplevel)
destino="$(dirname "$raiz")/$(basename "$raiz")-$nombre"

if [ -e "$destino" ]; then
  echo "Ya existe $destino. Elige otro nombre o retira esa copia." >&2
  exit 1
fi
if git -C "$raiz" show-ref --verify --quiet "refs/heads/$nombre"; then
  echo "La rama $nombre ya existe. Usa: git worktree add \"$destino\" $nombre" >&2
  exit 1
fi
if [ -n "$(git -C "$raiz" status --porcelain --untracked-files=no)" ]; then
  echo "Aviso: tienes cambios sin confirmar. El worktree parte del último commit y no los incluye."
fi

git -C "$raiz" worktree add "$destino" -b "$nombre"

# node_modules no se comparte entre worktrees: cada copia instala sus dependencias.
if [ -f "$destino/package.json" ] && grep -q '"devDependencies"' "$destino/package.json"; then
  (cd "$destino" && npm install --no-audit --no-fund)
fi

echo
git -C "$raiz" worktree list
echo
echo "Abre tu agente en: $destino"
