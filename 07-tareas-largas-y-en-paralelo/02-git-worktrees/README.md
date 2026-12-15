# 7.2 Git worktrees: una copia por tarea

Lección en el campus: [7.2 Git worktrees: una copia por tarea](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/c4318ef6-d2c2-4f0c-8939-a8854b0921e4)

Un worktree es otra carpeta de trabajo del mismo repositorio, con su propia rama. Cada agente trabaja en la suya sin pisar a los demás. Los dos scripts de esta carpeta crean y retiran worktrees con los cuidados de la lección ya incluidos.

## Qué hay aquí

| Fichero | Qué hace además de `git worktree` |
|---|---|
| `crear-worktree.sh` | Crea la copia junto al repositorio (`../tareas-buscar`), con la rama del mismo nombre. Avisa si tienes cambios sin confirmar que la copia no llevará e instala dependencias si el proyecto las tiene, porque `node_modules` no se comparte. |
| `retirar-worktree.sh` | Se niega a retirar una copia con cambios sin confirmar. Borra la rama solo si ya está integrada; si no, la conserva. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/tareas
cd ~/practicas/tareas
sh "$CURSO/07-tareas-largas-y-en-paralelo/02-git-worktrees/crear-worktree.sh" buscar
```

Se crea `~/practicas/tareas-buscar` en la rama `buscar`. Comprueba que las dos copias son independientes:

```bash
git worktree list
git status --short --branch
git -C ../tareas-buscar status --short --branch
```

Abre un agente en la copia nueva con una petición de solo lectura, como en la lección:

```bash
cd ../tareas-buscar
claude -p --permission-mode plan "Revisa la especificación de filtrar en docs. Sin editar archivos, indica en dos frases qué debe hacer y qué habría que probar."
cd ../tareas
```

Retírala desde el repositorio principal:

```bash
sh "$CURSO/07-tareas-largas-y-en-paralelo/02-git-worktrees/retirar-worktree.sh" buscar
```

Como la rama `buscar` no tiene commits propios, el script la borra; si tuviera trabajo sin integrar, la conservaría.

## Worktrees desde el arnés

| Arnés | Orden |
|---|---|
| Claude Code | `claude --worktree buscar` crea el worktree y abre la sesión en él. |
| Codex | `codex --worktree` abre la sesión en un worktree gestionado. Crea una rama si quieres conservar el trabajo. |
| OpenCode | `opencode run --worktree=buscar "tarea"` lanza la tarea en un worktree nuevo. |
| Pi | Crea la copia con el script o con `git worktree add` y abre `pi` en esa carpeta. |

Con los scripts sabes exactamente dónde queda cada copia y qué rama usa, sea cual sea el arnés.
