# 9.1 Modo sin interfaz: el agente en un script

Lección en el campus: [9.1 Modo sin interfaz: el agente en un script](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/5ab3bcb3-9046-46c1-b415-f3264581c72e)

Sin interfaz, el agente recibe la petición por argumento y devuelve un resultado que otro programa puede leer. Es la pieza que permite llevarlo a la integración continua. `sin-interfaz.sh` lanza la petición de la lección con el arnés que elijas, comprueba el código de salida y extrae la respuesta de su JSON.

## Qué hay aquí

- `sin-interfaz.sh`: una orden por arnés, en modo de solo lectura, y el filtro `jq` que corresponde a su formato de salida.

| Arnés | Orden | Salida | Dónde está la respuesta |
|---|---|---|---|
| Claude Code | `claude -p --output-format json` | Un objeto JSON | `.result`; el uso, en `.usage` y `.total_cost_usd` |
| Codex | `codex exec --json -o fichero` | Eventos JSONL | El último mensaje, en el fichero de `-o` |
| OpenCode | `opencode run --format json` | Eventos JSONL | Los eventos `text`, en `.part.text` |
| Pi | `pi -p --mode json` | Eventos JSONL | El evento `agent_end`; el uso, en cada `turn_end` |

Cada formato tiene sus propios campos: no reutilices un filtro de un arnés en otro.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/sin-interfaz
cd ~/practicas/sin-interfaz
echo ".sin-interfaz/" >> .gitignore
sh "$CURSO/09-integracion-continua/01-modo-sin-interfaz/sin-interfaz.sh" claude
```

Cambia `claude` por `codex`, `opencode` o `pi`. Con un segundo argumento cambias la petición:

```bash
sh "$CURSO/09-integracion-continua/01-modo-sin-interfaz/sin-interfaz.sh" pi "Indica qué scripts declara package.json, sin ejecutarlos."
```

Las salidas completas quedan en `.sin-interfaz/`. Contienen rutas de tu equipo: no las subas a un repositorio.

## Lo que comprueba el script y lo que no

- Si la orden termina con error, no sigue: un fichero de salida de una orden fallida no es una revisión.
- No comprueba que la respuesta sea correcta. Eso lo decides tú, como con cualquier resultado del agente.
- Las cifras de uso cambian entre ejecuciones y proveedores; compara su significado en la documentación de cada arnés antes de sumarlas.
