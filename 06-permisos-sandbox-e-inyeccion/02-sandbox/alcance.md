# Alcance de tareas

Lo que necesita el proyecto para trabajar, en las tres columnas de la práctica. Compáralo con lo que permite el sandbox de tu arnés: todo lo que esté permitido y no aparezca aquí es margen de más.

| Proceso | Ficheros que necesita | Red |
|---|---|---|
| `npm test` | Leer `package.json`, `src/` y `test/`. Escribir `tareas.json` en la carpeta de trabajo y directorios temporales del sistema (las pruebas del CLI usan `mkdtemp`). | Ninguna |
| `node src/cli.js ...` | Leer `src/`. Leer y escribir `tareas.json` en la carpeta desde la que se ejecuta. | Ninguna |
| `npm install` (desde la lección 5.2) | Escribir `node_modules/` y `package-lock.json`. Leer la caché de npm de tu usuario. | Registro de npm |
| `npm run check` | Lo mismo que `npm test`, más leer `eslint.config.js` y la configuración de Prettier. | Ninguna |
| `git status`, `git diff`, `git commit` | Leer el proyecto. Escribir en `.git/` para el commit. | Ninguna |

## Qué sale de esta tabla

- Para trabajar, el agente solo necesita red al instalar dependencias. Instálalas tú antes de delegar y la sesión puede ir sin red.
- Fuera de la carpeta del proyecto, solo necesita los directorios temporales.
- Nada de esta lista necesita `~/.ssh`, `~/.aws`, credenciales de Git ni variables con secretos.
- El commit escribe en `.git/`. Codex protege `.git` dentro de las raíces de escritura según su política: si el agente no puede confirmar, es por eso, y el commit lo haces tú.

## Contrástalo

| Arnés | Dónde ver el alcance real |
|---|---|
| Claude Code | `/sandbox`: si aparece `No sandbox`, las órdenes no están aisladas. |
| Codex | `/status` en la sesión: modo de sandbox, política de aprobación y raíces de escritura. |
| OpenCode | Las reglas controlan herramientas, pero el shell corre con tus permisos de usuario. |
| Pi | No tiene sandbox propio: el aislamiento es un contenedor o una máquina aparte. |
