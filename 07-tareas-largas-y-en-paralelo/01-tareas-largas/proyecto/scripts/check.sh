#!/bin/sh
# Comprueba que el punto de partida arranca en verde.
cd "$(dirname "$0")/.."
salida=$(npm test --silent 2>&1)
codigo=$?
echo "$salida" | tail -5
if [ "$codigo" -eq 0 ]; then
  echo "CHECK_OK: pruebas en verde"
else
  echo "CHECK_FAIL: las pruebas del punto de partida fallan"
  exit 1
fi
