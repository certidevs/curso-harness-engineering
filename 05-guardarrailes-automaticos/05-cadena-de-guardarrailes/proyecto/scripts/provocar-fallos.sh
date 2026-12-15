#!/bin/sh
# Provoca, uno a uno, los tres fallos de la lección e intenta un commit con cada uno.
# Comprueba que el hook pre-commit bloquea los tres y deja la copia como estaba.
#
# Uso, desde la raíz de la copia y con el hook activado (git config core.hooksPath .githooks):
#   sh scripts/provocar-fallos.sh
set -u
cd "$(dirname "$0")/.."

if [ "$(git config core.hooksPath)" != ".githooks" ]; then
  echo "Activa antes el hook: git config core.hooksPath .githooks" >&2
  exit 1
fi
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "Hay cambios sin confirmar. Confírmalos o guárdalos antes de ejecutar el script." >&2
  exit 1
fi

intentar() {
  descripcion=$1
  fichero=$2
  git add "$fichero"
  if git commit -q -m "fallo provocado: $descripcion" >/dev/null 2>&1; then
    echo "NO BLOQUEADO: $descripcion. El commit se ha creado; revisa el hook."
    git reset -q --soft HEAD~1
  else
    echo "Bloqueado: $descripcion"
  fi
  git restore --staged "$fichero"
  git checkout -- "$fichero"
}

cambiar() {
  node -e '
    const fs = require("node:fs");
    const [fichero, antes, despues] = process.argv.slice(1);
    const texto = fs.readFileSync(fichero, "utf8");
    if (!texto.includes(antes)) { console.error("No encuentro el texto en " + fichero); process.exit(1); }
    fs.writeFileSync(fichero, texto.replace(antes, despues));
  ' "$@"
}

cambiar src/tareas.js " === " " == " && intentar "lint (== en vez de ===)" src/tareas.js
cambiar src/tareas.js "export function" "export   function" && intentar "formato (espacios de más)" src/tareas.js
cambiar test/tareas.test.js "assert.equal(listar().length, 2)" "assert.equal(listar().length, 3)" && intentar "prueba (expectativa cambiada)" test/tareas.test.js

echo
git status --short
echo "Último commit: $(git log -1 --oneline)"
