#!/bin/sh
# Arranque de cada sesión: si las pruebas fallan, el script se detiene y lo ves antes de editar.
set -e
npm test
