# 2.2 Repositorios pensados para agentes

Lección en el campus: [2.2 Repositorios pensados para agentes](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/e0aac26d-c190-48d9-a64d-4b2201ad301b)

Un mapa versionado le dice al agente qué es el proyecto, cómo se comprueba y dónde está el detalle. `proyecto/` es la plantilla con el mapa de la lección y una regla local para las pruebas, en el formato que descubre cada arnés.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `AGENTS.md` | El mapa: qué es `tareas`, las dos órdenes que funcionan y dónde está la especificación de `filtrar`. Lo leen Codex, OpenCode y Pi. |
| `CLAUDE.md` | Una sola línea, `@AGENTS.md`, para que Claude Code importe el mismo mapa sin duplicarlo. |
| `test/AGENTS.md` | Regla que solo afecta a las pruebas: nombres descriptivos. |
| `test/CLAUDE.md` | Importa la regla local para Claude Code cuando trabaja en `test/`. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 02-contexto-e-instrucciones/02-repositorios-pensados-para-agentes/proyecto ~/practicas/mapa
cd ~/practicas/mapa
npm test
node src/cli.js listar
```

Las dos órdenes del mapa funcionan: compruébalo antes de fiarte de él. Después abre una sesión nueva en la raíz y pide:

```text
Indica qué instrucciones de proyecto has recibido y qué orden ejecutarías para comprobar los cambios. No modifiques archivos.
```

La respuesta debe citar `AGENTS.md` (en Claude Code, importado desde `CLAUDE.md`) y proponer `npm test`.

## Cuándo se carga la regla de test/

Cada arnés descubre los ficheros anidados de forma distinta:

| Arnés | Cómo comprobarlo |
|---|---|
| Claude Code | Carga `test/CLAUDE.md` cuando trabaja con ficheros de `test/`. Pide que lea `test/tareas.test.js` y pregunta qué regla aplica. |
| Codex | Lee un `AGENTS.md` por directorio, desde la raíz hasta donde arranca. Abre otra sesión desde `test/`. |
| OpenCode | Descubre los `AGENTS.md` anidados al explorar la carpeta. Pide que explore `test/`. |
| Pi | Lee los ficheros de contexto al arrancar. Abre otra sesión desde `test/`. |

Una pregunta para comprobarlo:

```text
Lee test/tareas.test.js y test/AGENTS.md; explica qué instrucción específica se aplica a las pruebas. No modifiques archivos.
```

Esa pregunta nombra el fichero, así que la respuesta no demuestra que el arnés lo habría cargado solo. Para saberlo, pregunta sin nombrarlo y revisa qué ficheros declara haber leído.
