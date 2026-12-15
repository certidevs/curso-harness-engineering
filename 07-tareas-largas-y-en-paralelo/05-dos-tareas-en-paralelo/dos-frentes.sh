#!/bin/sh
# Crea dos worktrees y lanza en paralelo un agente sin interfaz en cada uno: ordenar y contar.
# Espera a los dos y muestra qué ha cambiado en cada copia. No confirma ni integra nada: eso lo revisas tú.
#
# Uso, desde la raíz de una copia de la plantilla:
#   sh "$CURSO/07-tareas-largas-y-en-paralelo/05-dos-tareas-en-paralelo/dos-frentes.sh" [claude|codex]
set -u
arnes=${1:-claude}
raiz=$(git rev-parse --show-toplevel) || exit 1
base=$(basename "$raiz")
padre=$(dirname "$raiz")
command -v "$arnes" >/dev/null 2>&1 || { echo "No encuentro $arnes en el PATH." >&2; exit 1; }

peticion_orden='Crea solo src/orden.js y test/orden.test.js. Exporta ordenar(tareas): devuelve una copia del array ordenada por titulo con localeCompare en español. Prueba array vacío y títulos desordenados. No toques ningún otro archivo. Ejecuta npm test y resume en dos frases.'
peticion_contar='Crea solo src/contar.js y test/contar.test.js. Exporta contar(tareas): devuelve {pendientes, completadas}, contando hecha false y true. Prueba array vacío y ambos estados. No toques ningún otro archivo. Ejecuta npm test y resume en dos frases.'

lanzar() {
  carpeta=$1
  peticion=$2
  registro=$3
  case "$arnes" in
    claude) (cd "$carpeta" && claude -p --permission-mode acceptEdits --allowedTools "Bash(npm test)" "$peticion") > "$registro" 2>&1 ;;
    codex) (cd "$carpeta" && codex exec --sandbox workspace-write "$peticion") > "$registro" 2>&1 ;;
    *) echo "Arnés no admitido en este script: $arnes (usa claude o codex)" > "$registro"; return 1 ;;
  esac
}

for rama in orden contar; do
  if [ -e "$padre/$base-$rama" ]; then
    echo "Ya existe $padre/$base-$rama: retírala antes de empezar." >&2
    exit 1
  fi
  git -C "$raiz" worktree add -q "$padre/$base-$rama" -b "$rama" || exit 1
done
git -C "$raiz" worktree list

echo "Lanzando los dos agentes en paralelo con $arnes..."
lanzar "$padre/$base-orden" "$peticion_orden" "$raiz/.resultado-orden.txt" &
pid_orden=$!
lanzar "$padre/$base-contar" "$peticion_contar" "$raiz/.resultado-contar.txt" &
pid_contar=$!
wait "$pid_orden"; codigo_orden=$?
wait "$pid_contar"; codigo_contar=$?

for rama in orden contar; do
  echo
  echo "== $rama"
  cat "$raiz/.resultado-$rama.txt"
  echo
  echo "Ficheros cambiados en $base-$rama:"
  git -C "$padre/$base-$rama" status --short
done

echo
echo "Revisa cada copia, ejecuta npm test en ellas y confírmalas en su rama antes de integrar."
[ "$codigo_orden" -eq 0 ] && [ "$codigo_contar" -eq 0 ]
