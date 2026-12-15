# Las piezas del arnés de tareas

Clasificación de la plantilla de `tareas` en las cuatro piezas del arnés. Rellena tu propia versión antes de mirar esta; lo útil es contrastar.

## Entorno: dónde corre el agente

| Elemento | Qué aporta | Riesgo si se equivoca |
|---|---|---|
| La copia de trabajo de `tareas` en tu terminal | El agente ve la carpeta del proyecto con tu usuario y tus credenciales | Lo que haga lo hace con tus permisos |
| Git con un commit inicial | Permite revisar con `git diff` y deshacer con `git checkout` | Sin Git, un cambio malo no se ve ni se deshace con facilidad |
| Node.js | Ejecuta el CLI y las pruebas | Una versión antigua puede hacer fallar el ejecutor de pruebas |
| `tareas.json` en la carpeta de trabajo | Los datos del CLI | Las pruebas lo borran y lo recrean: no guardes ahí nada que quieras conservar |

## Herramientas: qué puede hacer

| Operación | Ejemplo en tareas | Reversible |
|---|---|---|
| Leer | `README.md`, `package.json`, `src/`, `test/`, `docs/especificacion-filtrar.md` | No cambia nada |
| Buscar | Localizar `listar` en `src/` y en `test/` | No cambia nada |
| Editar | Cambiar `src/tareas.js` o añadir una prueba | Sí, con Git |
| Ejecutar | `npm test`, `node src/cli.js listar` | Depende de la orden: `npm test` sí, `git push` no |

## Señales: cómo sabe si acertó

| Señal | Qué devuelve | Qué no cubre |
|---|---|---|
| `npm test` | TAP con `ok` o `not ok` por prueba, `# pass 6`, `# fail 0` y código de salida 0 | `filtrar`, que todavía no existe ni tiene pruebas |
| El mensaje de una prueba fallida | Valor esperado, valor obtenido y fichero con línea | Por qué falla: eso lo deduce quien lo lee |
| La salida del CLI | Lo que ve quien lo usa (`tarea añadida`, `comando desconocido`) | Nada que no se ejecute |

## Límites: qué no puede hacer

La plantilla no trae ninguno. No hay reglas de permisos ni sandbox: el único freno son las aprobaciones por defecto de tu arnés. Las instrucciones de `README.md` ("no modifiques `scripts/check.sh` ni `scripts/verify.sh`") son una guía, no un límite: nada impide editarlos.

## El límite que configuraría primero

Bloquear `git push` y pedir confirmación antes de cada commit, para que nada salga de tu equipo sin revisarlo. Cómo se configura en cada arnés:

| Arnés | Configuración |
|---|---|
| Claude Code | `.claude/settings.json` con `"ask": ["Bash(git commit *)"]` y `"deny": ["Bash(git push *)"]` |
| Codex | `approval_policy = "on-request"` y `sandbox_mode = "workspace-write"` en `.codex/config.toml` |
| OpenCode | Reglas en `opencode.json`: `shell` con `git push *` en `deny` y `git commit *` en `ask` |
| Pi | Arrancar con `--tools read,grep,find,ls` cuando la tarea es de solo lectura; para más, una extensión revisada o un contenedor |

Los ficheros completos están en `06-permisos-sandbox-e-inyeccion/04-endurecer-los-permisos/proyecto`.

## Guías y sensores

- Guías (antes de actuar): `README.md`, la especificación de `filtrar` y, más adelante, `AGENTS.md`.
- Sensores (después de actuar): `npm test` y, más adelante, el lint, los hooks y la revisión.
