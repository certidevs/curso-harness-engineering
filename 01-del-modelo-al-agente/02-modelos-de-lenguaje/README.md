# 1.2 Modelos de lenguaje para programar

Lección en el campus: [1.2 Modelos de lenguaje para programar](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/e6d505b8-4cbf-4a4a-975e-5c0784b5e140)

La lección mide cuánto ocupa un fichero de instrucciones en tokens y observa una llamada a herramienta real en JSON. Aquí tienes los dos scripts listos y el `AGENTS.md` que se mide.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `AGENTS.md` | El mapa completo de `tareas` que se mide en la lección: 121 palabras y 241 tokens con la codificación `o200k_base`. |
| `contar-tokens.py` | Cuenta palabras y tokens de cualquier fichero con el tokenizador de OpenAI (`tiktoken`). |
| `traza-pi.sh` | Lanza Pi sin interfaz con solo la herramienta `read`, guarda la traza y muestra el contenido y el uso de tokens de cada turno. |

## Contar tokens

Una vez, prepara un entorno con `tiktoken`:

```bash
python3 -m venv ~/.venv-tokens
~/.venv-tokens/bin/pip install tiktoken
```

Y mide:

```bash
~/.venv-tokens/bin/python "$CURSO/01-del-modelo-al-agente/02-modelos-de-lenguaje/contar-tokens.py" "$CURSO/01-del-modelo-al-agente/02-modelos-de-lenguaje/AGENTS.md"
```

Resultado:

```text
AGENTS.md: 121 palabras, 241 tokens con o200k_base
```

Prueba también con `cl100k_base` como segundo argumento: el mismo texto da otra cifra, porque cada tokenizador corta el texto de forma distinta. Ninguna de las dos es el consumo de una sesión, que suma instrucciones del sistema, herramientas, historial y resultados de órdenes. Si prefieres no instalar nada, pega el fichero en el [tokenizador web de OpenAI](https://platform.openai.com/tokenizer).

## Ver una llamada a herramienta

Necesitas Pi con un proveedor configurado y `jq`. Desde la raíz de una copia de la plantilla:

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/traza
cd ~/practicas/traza
sh "$CURSO/01-del-modelo-al-agente/02-modelos-de-lenguaje/traza-pi.sh"
```

Verás dos turnos. En el primero el modelo no responde: pide la herramienta `read` con la ruta `package.json`. En el segundo responde con `npm test`. El uso de cada turno incluye `cacheRead`: en el segundo, parte de la entrada se lee de caché porque repite el prefijo del primero. Las cifras cambian con cada ejecución y proveedor.

La traza queda en `traza.jsonl` dentro de tu copia. Contiene rutas de tu equipo: bórrala cuando termines (`rm traza.jsonl`) y no la subas a ningún repositorio.

## Si algo falla

- `No encuentro pi`: instala Pi desde [pi.dev](https://pi.dev) y configura un proveedor con `pi` en modo interactivo.
- La traza solo tiene un evento de error: el proveedor no está configurado o ha rechazado la petición. Resuélvelo antes de interpretar nada.
