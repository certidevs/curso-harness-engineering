#!/bin/sh
# Ejecuta una petición sin interfaz con el arnés indicado, comprueba el código de salida
# y extrae la respuesta de su salida estructurada con jq.
#
# Uso, desde la raíz de una copia de tareas:
#   sh "$CURSO/09-integracion-continua/01-modo-sin-interfaz/sin-interfaz.sh" claude|codex|opencode|pi ["petición"]
# Los ficheros de salida quedan en .sin-interfaz/ (añádelo a .gitignore).
arnes=${1:?Indica el arnés: claude, codex, opencode o pi}
peticion=${2:-Resume package.json sin modificar archivos.}
command -v "$arnes" >/dev/null 2>&1 || { echo "No encuentro $arnes en el PATH." >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "No encuentro jq." >&2; exit 1; }
mkdir -p .sin-interfaz
s=.sin-interfaz

case "$arnes" in
  claude) claude -p "$peticion" --tools "Read,Grep,Glob" --output-format json > "$s/claude.json" ;;
  codex) codex exec --sandbox read-only --json -o "$s/codex-respuesta.txt" "$peticion" > "$s/codex.jsonl" 2> "$s/codex.log" ;;
  opencode) opencode run --agent plan --format json "$peticion" > "$s/opencode.jsonl" ;;
  pi) pi -p --tools read,grep,find,ls --mode json "$peticion" < /dev/null > "$s/pi.jsonl" ;;
  *) echo "Arnés no reconocido: $arnes" >&2; exit 1 ;;
esac
codigo=$?
if [ "$codigo" -ne 0 ]; then
  echo "La orden ha terminado con código $codigo: no uses su salida como resultado válido." >&2
  exit "$codigo"
fi

echo "Respuesta:"
case "$arnes" in
  claude)
    jq -r '.result' "$s/claude.json"
    echo; echo "Uso y coste:"
    jq '{usage: (.usage | {input_tokens, output_tokens, cache_read_input_tokens}), total_cost_usd}' "$s/claude.json" ;;
  codex)
    cat "$s/codex-respuesta.txt"
    echo; echo "Tipos de evento:"
    jq -r '.type' "$s/codex.jsonl" | sort | uniq -c ;;
  opencode)
    jq -r 'select(.type == "text") | .part.text' "$s/opencode.jsonl" ;;
  pi)
    jq -r 'select(.type == "agent_end") | .messages[-1].content[] | select(.type == "text") | .text' "$s/pi.jsonl"
    echo; echo "Uso por turno:"
    jq -c 'select(.type == "turn_end") | .message.usage | {input, output, cacheRead, totalTokens}' "$s/pi.jsonl" ;;
esac
