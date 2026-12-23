#!/bin/sh
# Ejecuta la suite completa y comprueba las piezas del arnés.
# No necesitas modificar este fichero: tú trabajas con src/ y test/.
set -u
cd "$(dirname "$0")/.."

salida=$(npm test --silent 2>&1)
codigo=$?
echo "$salida" | tail -15

pass=$(echo "$salida" | grep -oE '^# pass [0-9]+' | grep -oE '[0-9]+' | head -1)
fail=$(echo "$salida" | grep -oE '^# fail [0-9]+' | grep -oE '[0-9]+' | head -1)

arnes=1
falta() { echo "falta: $1"; arnes=0; }
grep -q "npm run" .githooks/pre-commit 2>/dev/null || falta ".githooks/pre-commit que ejecute npm run"
# Límites del agente en el fichero del arnés elegido: basta con uno de los cuatro.
limites=0
grep -q '"deny"' .claude/settings.json 2>/dev/null && limites=1
grep -qE 'sandbox_mode|approval_policy' .codex/config.toml 2>/dev/null && limites=1
grep -qE '"permissions?"' opencode.json opencode.jsonc 2>/dev/null && limites=1
grep -q -- '--tools' .github/workflows/ci.yml 2>/dev/null && limites=1
[ "$limites" = "1" ] || falta "los límites del agente (ver los requisitos del enunciado)"
[ -f .githooks/pre-commit ] && [ ! -x .githooks/pre-commit ] && echo "aviso: Git ignora un hook sin permiso de ejecución (chmod +x .githooks/pre-commit)"
[ -f AGENTS.md ] || falta "AGENTS.md"
[ -f .github/workflows/ci.yml ] || falta ".github/workflows/ci.yml"
npm run --silent lint >/dev/null 2>&1 || falta "que npm run lint termine bien (si usas ESLint, ejecuta antes npm install)"

if [ "$codigo" -eq 0 ] && [ "${fail:-1}" = "0" ] && [ "${pass:-0}" -ge 10 ] && [ "$arnes" = "1" ]; then
  echo "VERIFY_OK: $pass pruebas superadas y arnés completo"
else
  echo "VERIFY_FAIL: ${pass:-0} superadas, ${fail:-?} fallidas, arnes=$arnes"
  exit 1
fi
