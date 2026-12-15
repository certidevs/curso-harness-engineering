# 10.1 Medir el arnés: coste, tiempos y aciertos

Lección en el campus: [10.1 Medir el arnés: coste, tiempos y aciertos](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/1a445f11-0b12-414f-acb7-c720ac4dfa8f)

Sin medidas no sabes si un cambio en el arnés mejora algo. La medida mínima es una fila por tarea: arnés, intentos, tiempo, tokens, coste estimado y, sobre todo, si acertó. Esta carpeta trae la hoja con esas columnas y un script que mide una petición y añade la fila.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `medidas.csv` | La hoja de medidas, con la fila de la ejecución de la lección: 4,09 segundos, 274 tokens de salida y 0,0095 dólares estimados. Ábrela con cualquier hoja de cálculo. |
| `medir.sh` | Lanza la petición con Claude Code o Pi en solo lectura, mide la duración, extrae tokens y coste de su JSON y añade la fila con el acierto como `pendiente`. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/medir
cd ~/practicas/medir
cp "$CURSO/10-medir-y-mantener/01-medir-el-arnes/medidas.csv" .
sh "$CURSO/10-medir-y-mantener/01-medir-el-arnes/medir.sh" claude
```

Lee la respuesta, compárala con `package.json` y edita la fila: `acierto` a `sí` o `no` y los minutos de revisión. Repite con `pi` para tener dos filas comparables. Si un dato no existe, déjalo como `no disponible`: un cero es una cifra falsa.

## Codex y OpenCode

| Arnés | Dónde está el uso |
|---|---|
| Codex | `codex exec --json` emite eventos con el uso de tokens; el coste lo consultas en tu proveedor. |
| OpenCode | Tras la petición, `opencode stats --project . --cost` muestra tokens y coste del proyecto. Comprueba que el periodo corresponde a tu prueba. |

Anota sus filas a mano con las mismas columnas.

## Qué no medir así

- Una sola ejecución no es una comparación: repite cada tarea varias veces antes de concluir.
- Las cifras de tokens de cada arnés no significan lo mismo (caché incluida o no). Compara filas del mismo arnés.
- Guarda solo lo necesario: nada de prompts con datos personales ni trazas completas en una hoja compartida.
