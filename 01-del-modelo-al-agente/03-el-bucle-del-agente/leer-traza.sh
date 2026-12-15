#!/bin/sh
# Extrae de una traza JSON de Pi los cuatro momentos del bucle: eventos, petición de herramienta,
# resultado de la herramienta y respuesta final.
#
# Uso: sh leer-traza.sh traza.jsonl
set -e
command -v jq >/dev/null 2>&1 || { echo "No encuentro jq. Instálalo con tu gestor de paquetes." >&2; exit 1; }
traza=${1:?Indica el fichero de traza}

echo "1. Eventos de la traza (los consecutivos iguales, agrupados):"
jq -r '.type' "$traza" | uniq -c
echo
echo "2. El modelo pide una herramienta:"
jq -c 'select(.type == "tool_execution_start") | {type, toolName, args}' "$traza"
echo
echo "3. El arnés la ejecuta y devuelve el resultado (primeros 90 caracteres):"
jq -c 'select(.type == "tool_execution_end") | {toolName, resultado: .result.content[0].text[0:90]}' "$traza"
echo
echo "4. Respuesta final:"
jq -r 'select(.type == "agent_end") | .messages[-1].content[] | select(.type == "text") | .text' "$traza"
