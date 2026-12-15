#!/bin/sh
# Crea una copia de trabajo de un proyecto del curso, fuera del clon, con Git inicializado.
#
# Uso: sh herramientas/copia-de-trabajo.sh <carpeta-del-proyecto> <carpeta-destino>
# Ejemplo: sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/tareas
set -e

origen=$1
destino=$2
if [ -z "$origen" ] || [ -z "$destino" ]; then
  echo "Uso: sh herramientas/copia-de-trabajo.sh <carpeta-del-proyecto> <carpeta-destino>" >&2
  exit 1
fi
if [ ! -f "$origen/package.json" ]; then
  echo "$origen no es un proyecto: indica plantilla o la carpeta proyecto de una lección" >&2
  exit 1
fi
if [ -e "$destino" ]; then
  echo "$destino ya existe: elige otra carpeta para no pisar tu trabajo" >&2
  exit 1
fi

mkdir -p "$destino"
cp -R "$origen"/. "$destino"/
cd "$destino"

# Las dependencias se instalan antes del primer commit para que package-lock.json quede confirmado.
if grep -q '"devDependencies"' package.json; then
  echo "Instalando dependencias..."
  npm install --no-audit --no-fund --silent
fi

git init -q
git checkout -q -b main 2>/dev/null || true
git add -A
if ! git commit -q -m "Punto de partida" 2>/dev/null; then
  echo "No se ha podido hacer el primer commit. Configura tu identidad de Git y vuelve a intentarlo:" >&2
  echo "  git config --global user.name \"Tu nombre\"" >&2
  echo "  git config --global user.email tu@correo" >&2
  echo "La copia está en $destino; después ejecuta: git add -A && git commit -m \"Punto de partida\"" >&2
  exit 1
fi


if [ -d .githooks ]; then
  echo "Este proyecto trae hooks de Git en .githooks/. Actívalos dentro de la copia con:"
  echo "  git config core.hooksPath .githooks"
fi
echo "Copia lista en $destino"
echo "Entra con: cd $destino"
