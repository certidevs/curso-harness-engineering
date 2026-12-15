# 7.3 Tareas en segundo plano y en la nube

Lección en el campus: [7.3 Tareas en segundo plano y en la nube](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/06c3f046-9cd0-4d6e-b648-dd9792c9650e)

Una tarea en segundo plano sigue trabajando mientras haces otra cosa; una tarea en la nube, además, no necesita tu equipo. En los dos casos la tarea lleva la misma especificación, los mismos límites y la misma revisión que una interactiva. Esta carpeta trae un script para lanzar una tarea de fondo con cualquiera de los cuatro arneses y las órdenes de cada uno.

## Qué hay aquí

- `lanzar-en-segundo-plano.sh`: lanza la petición de la lección sin interfaz y con `nohup`, y te dice cómo seguirla, comprobarla y detenerla. Cada arnés arranca limitado:

| Arnés | Límite | Puede ejecutar `npm test` |
|---|---|---|
| Claude Code | Herramientas de lectura y solo la orden `npm test` | Sí |
| Codex | Sandbox de solo lectura | Lo intenta, pero las pruebas escriben `tareas.json` y el sandbox lo impide: es el límite funcionando |
| OpenCode | Agente `plan`: no edita, pero puede usar el shell | Sí |
| Pi | Solo herramientas de lectura | No; lo indicará en su respuesta |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/fondo
cd ~/practicas/fondo
sh "$CURSO/07-tareas-largas-y-en-paralelo/03-segundo-plano-y-nube/lanzar-en-segundo-plano.sh" claude
tail -f tarea-de-fondo-claude.log
```

Cambia `claude` por `codex`, `opencode` o `pi`. Cuando termine, revisa el registro y comprueba con `git status --short` que no ha cambiado nada más que los ficheros de registro y `tareas.json`. Bórralos al acabar:

```bash
rm -f tarea-de-fondo-*.log tarea-de-fondo-*.pid tareas.json
```

Este script es segundo plano local: depende de tu equipo. Si lo apagas o se suspende, la tarea se detiene.

## Segundo plano y nube en cada arnés

| Arnés | Segundo plano | Nube o servidor |
|---|---|---|
| Claude Code | `claude --bg "petición"` devuelve un identificador; `claude agents` lista las sesiones. La ayuda lo limita a usuarios con clave de API. | `claude --cloud "petición"` crea una sesión en la nube. |
| Codex | La aplicación continúa un chat en segundo plano en un worktree. | Codex Cloud ejecuta tareas en un entorno remoto con tus repositorios; desde la CLI, `codex --cloud`. |
| OpenCode | `opencode serve` arranca un servidor; `opencode session list` enumera sesiones. | El servidor corre donde lo arranques: no es una nube del proveedor. |
| Pi | Sesiones guardadas que se reanudan con `pi -c` (la última) o `pi -r` (eliges una). | Lo que prepares tú: una máquina o un contenedor remotos con Pi instalado. |

## Antes de delegar fuera de tu vista

- Qué repositorio y qué revisión verá la tarea.
- Qué credenciales y qué red necesita. En la nube, los secretos van en las variables del entorno, nunca en el repositorio.
- Cómo consultarás el resultado y cómo lo revisarás: diff, pruebas y, si toca algo sensible, una persona.

Si una tarea no se puede revisar como un cambio normal, todavía no se puede delegar.
