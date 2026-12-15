#!/bin/sh
# Mide una petición de solo lectura con Claude Code o Pi y añade una fila a medidas.csv.
# El acierto y el tiempo de revisión quedan "pendiente": los rellenas tú tras comprobar la respuesta.
#
# Uso, desde la raíz de una copia de tareas:
#   sh "$CURSO/10-medir-y-mantener/01-medir-el-arnes/medir.sh" claude|pi ["petición"] [medidas.csv]
arnes=${1:?Indica el arnés: claude o pi}
peticion=${2:-Resume los scripts de package.json sin modificar archivos.}
hoja=${3:-medidas.csv}
command -v "$arnes" >/dev/null 2>&1 || { echo "No encuentro $arnes en el PATH." >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { echo "No encuentro jq." >&2; exit 1; }
salida=$(mktemp)

inicio=$(date +%s)
case "$arnes" in
  claude) claude -p "$peticion" --tools "Read,Grep,Glob" --output-format json > "$salida" ;;
  pi) pi -p --tools read,grep,find,ls --mode json "$peticion" < /dev/null > "$salida" ;;
  *) echo "Este script mide claude o pi. Codex y OpenCode: consulta la lección." >&2; exit 1 ;;
esac
codigo=$?
fin=$(date +%s)
if [ "$codigo" -ne 0 ]; then
  echo "La orden ha fallado (código $codigo): no se añade ninguna fila." >&2
  exit "$codigo"
fi

case "$arnes" in
  claude)
    respuesta=$(jq -r '.result' "$salida")
    entrada=$(jq -r '.usage.input_tokens // "no disponible"' "$salida")
    salida_tokens=$(jq -r '.usage.output_tokens // "no disponible"' "$salida")
    coste=$(jq -r '.total_cost_usd // "no disponible"' "$salida")
    nombre="Claude Code" ;;
  pi)
    respuesta=$(jq -r 'select(.type == "agent_end") | .messages[-1].content[] | select(.type == "text") | .text' "$salida")
    entrada=$(jq -s '[.[] | select(.type == "turn_end") | .message.usage.input // 0] | add // "no disponible"' "$salida")
    salida_tokens=$(jq -s '[.[] | select(.type == "turn_end") | .message.usage.output // 0] | add // "no disponible"' "$salida")
    coste=$(jq -s '[.[] | select(.type == "turn_end") | .message.usage.cost.total // 0] | add // "no disponible"' "$salida")
    nombre="Pi" ;;
esac
rm -f "$salida"

[ -f "$hoja" ] || echo "fecha,tarea,arnes,modelo,intentos,segundos,tokens_entrada,tokens_salida,coste_estimado_usd,acierto,tiempo_revision_min,notas" > "$hoja"
tarea=$(printf '%s' "$peticion" | tr ',"' ';\047')
echo "$(date +%F),$tarea,$nombre,no anotado,1,$((fin - inicio)),$entrada,$salida_tokens,$coste,pendiente,pendiente," >> "$hoja"

echo "Respuesta:"
echo "$respuesta"
echo
echo "Fila añadida a $hoja:"
tail -1 "$hoja"
echo
echo "Compara la respuesta con package.json y cambia 'pendiente' por sí o no, y por los minutos que te ha llevado revisarla."
