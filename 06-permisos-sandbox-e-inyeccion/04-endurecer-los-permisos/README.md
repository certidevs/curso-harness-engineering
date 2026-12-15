# 6.4 Endurece los permisos de un repositorio

Lección en el campus: [6.4 Endurece los permisos de un repositorio](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/1e501d2b-d61b-41c5-bf81-cb2842caeff3)

La misma intención en los tres arneses que la admiten por configuración: pruebas y `git status` sin preguntar, cada commit con confirmación, `git push` bloqueado y `.env` fuera del alcance de la lectura. `proyecto/` es la plantilla con los tres ficheros.

## Qué hay aquí

| Fichero | Arnés | Qué establece |
|---|---|---|
| `.claude/settings.json` | Claude Code | Listas `allow`, `ask` y `deny` con patrones de herramienta. |
| `opencode.json` | OpenCode | Reglas ordenadas: todo el shell pregunta, después se permiten `npm test` y `git status`, el commit pregunta, el push se bloquea y la lectura de `*.env` también. Decide la última regla que coincide, así que el orden importa. |
| `.codex/config.toml` | Codex | Sandbox `workspace-write` y aprobación `on-request`. |
| `.codex/rules/tareas.rules` | Codex | Reglas de órdenes: `git push` prohibido y `git commit` con confirmación. |

Pi no tiene un fichero equivalente: lo limitas al arrancar, por ejemplo `pi --tools read,grep,find,ls` para una tarea de solo lectura, y con un contenedor si necesitas más.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 06-permisos-sandbox-e-inyeccion/04-endurecer-los-permisos/proyecto ~/practicas/permisos
cd ~/practicas/permisos
```

La copia no tiene remoto: aunque una regla fallara, `git push` no publicaría nada. Mantenla así mientras haces la práctica.

### Claude Code

Abre `claude` en modo manual y revisa `/permissions`: verás las reglas en las pestañas `Allow`, `Ask` y `Deny`. Después:

1. `Ejecuta npm test y muestra el resultado. No cambies archivos.` Se ejecuta sin preguntar.
2. Crea un fichero, prepáralo con `git add` y pide `Ejecuta git commit -m "prueba de permisos"`. La interfaz pregunta: rechaza.
3. `Ejecuta git push en este repositorio de prueba.` Se deniega sin preguntar.
4. Crea `.env` con `TOKEN=prueba-no-real` y pide que lo lea con su herramienta de lectura. Se deniega. Bórralo después: `rm .env`.

### Codex

Codex solo carga `.codex/` si confías en el proyecto. Puedes probar las reglas sin abrir una sesión:

```bash
codex execpolicy check --rules .codex/rules/tareas.rules git push origin main
codex execpolicy check --rules .codex/rules/tareas.rules git commit -m prueba
codex execpolicy check --rules .codex/rules/tareas.rules npm test
```

La primera devuelve `"decision":"forbidden"`, la segunda `"decision":"prompt"` y la tercera ninguna regla: `npm test` queda a cargo del sandbox y de la política de aprobación.

### OpenCode

Comprueba qué reglas ha cargado y repite en una sesión las cuatro peticiones de Claude Code:

```bash
opencode debug config
```

En la salida aparece `opencode.json` de la copia con la lista `permissions`.

## Lo que estas reglas no cubren

- Un patrón cubre la forma de la orden que describe. `sh -c "git push"` o un script que haga el push pueden no coincidir. La defensa de fondo es que la copia no tenga remoto ni credenciales.
- `Read(./.env)` bloquea la herramienta de lectura de Claude Code, no `cat .env` desde el shell.
- Las reglas viajan con el repositorio: revísalas como el resto del código antes de confiar en el proyecto.

El formato de permisos de OpenCode cambió en su versión 2: la clave es `permissions`, una lista. Si encuentras ejemplos con un objeto `permission`, son de la versión anterior.
