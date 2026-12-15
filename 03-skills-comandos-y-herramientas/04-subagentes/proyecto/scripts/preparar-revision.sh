#!/bin/sh
# Guarda en .revision/ una instantánea de los cambios pendientes para que el revisor
# la lea sin necesidad de shell. Vuelve a ejecutarlo antes de cada revisión.
set -e
cd "$(dirname "$0")/.."
mkdir -p .revision
git diff > .revision/diff.txt
git diff --cached > .revision/diff-preparado.txt
echo "Cambios sin preparar: $(grep -c '^diff --git' .revision/diff.txt || true) ficheros en .revision/diff.txt"
echo "Cambios preparados:   $(grep -c '^diff --git' .revision/diff-preparado.txt || true) ficheros en .revision/diff-preparado.txt"
