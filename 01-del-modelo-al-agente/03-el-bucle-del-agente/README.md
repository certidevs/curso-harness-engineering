# 1.3 El bucle del agente y sus herramientas

Lección en el campus: [1.3 El bucle del agente y sus herramientas](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/3b7b139b-a4a4-4aac-8c71-ed0fc56c4c9e)

El bucle del agente es una conversación entre el modelo y el arnés: el modelo pide una herramienta, el arnés la ejecuta y le devuelve el resultado, y el modelo decide el siguiente paso. Estos dos scripts graban una vuelta real con Pi y la separan en sus cuatro momentos.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `grabar-traza.sh` | Pide a Pi, sin interfaz y con solo la herramienta `read`, que lea `package.json`. Guarda la traza JSON y la analiza. |
| `leer-traza.sh` | Analiza cualquier traza de Pi: eventos, petición de herramienta, resultado y respuesta final. |

## Cómo usarlo

Necesitas Pi con un proveedor configurado y `jq`.

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/bucle
cd ~/practicas/bucle
sh "$CURSO/01-del-modelo-al-agente/03-el-bucle-del-agente/grabar-traza.sh"
```

Lo que debes encontrar en la salida:

1. La lista de eventos: inicio del agente, turnos, inicio y fin de la herramienta, fin del agente.
2. `tool_execution_start` con `"toolName":"read"` y, en `args`, la ruta `package.json`: la petición del modelo.
3. `tool_execution_end` con el comienzo del contenido de `package.json`: lo que el arnés le devuelve.
4. Una respuesta que menciona `npm test` y el ejecutor de pruebas de Node.

Para analizar otra traza sin volver a llamar al modelo:

```bash
sh "$CURSO/01-del-modelo-al-agente/03-el-bucle-del-agente/leer-traza.sh" traza.jsonl
```

## Qué demuestra y qué no

La traza muestra qué ocurrió en esa ejecución; otra ejecución de la misma petición puede seguir otro camino. Si el paso 2 sale vacío, el modelo respondió sin leer el fichero: no tomes su respuesta como comprobada. `--tools read` limita las herramientas de Pi, pero no aísla el proceso del sistema; eso lo verás en el módulo 6.

La traza queda en tu copia y contiene rutas de tu equipo. Bórrala al terminar y comprueba con `git status --short` que no queda nada más.
