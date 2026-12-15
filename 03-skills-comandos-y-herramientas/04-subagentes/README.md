# 3.4 Subagentes: contexto aislado para subtareas

Lección en el campus: [3.4 Subagentes: contexto aislado para subtareas](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/f9b2c6b8-2a88-4517-ac54-56dc0ea0d5be)

Un subagente trabaja con su propio contexto y devuelve solo su informe. Esta carpeta trae el revisor de la lección, limitado a leer y buscar, para Claude Code y OpenCode, y un script que prepara la instantánea del diff que revisa.

## Qué hay aquí

`proyecto/` es `tareas` con `filtrar` y `npm run check`, más:

| Fichero | Para qué sirve |
|---|---|
| `.claude/agents/revisor.md` | El revisor para Claude Code, con las herramientas `Read`, `Grep` y `Glob`: sin `Bash`, `Edit` ni `Write`. |
| `.opencode/agents/revisor.md` | El mismo revisor para OpenCode: niega todo y permite solo `read`, `grep` y `glob`, sin leer `.env`. |
| `scripts/preparar-revision.sh` | Guarda `git diff` y `git diff --cached` en `.revision/`, porque el revisor no tiene shell para obtenerlos. |
| `.gitignore` | Añade `.revision/` para que las instantáneas no se suban. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 03-skills-comandos-y-herramientas/04-subagentes/proyecto ~/practicas/subagentes
cd ~/practicas/subagentes
```

Introduce el fallo de la lección: en `src/cli.js` cambia `case "listar"` por `case "listarr"`. Prepara la instantánea y pide la revisión:

```bash
sh scripts/preparar-revision.sh
```

```text
Usa el subagente revisor para revisar .revision/diff.txt; comprueba el código relacionado e indica las pruebas que no hayas podido ejecutar.
```

En OpenCode, pide lo mismo nombrando al subagente revisor. El informe debe señalar que `listar` deja de funcionar desde el CLI y reconocer que no ha podido ejecutar las pruebas, porque no tiene shell. Contrasta el hallazgo con el diff y deshaz el cambio con `git checkout -- src/cli.js`.

La instantánea no se actualiza sola: vuelve a ejecutar `scripts/preparar-revision.sh` antes de cada revisión.

## En Codex y Pi

Codex admite subagentes configurables; consulta su documentación para definir uno de solo lectura. Pi no trae subagentes de serie: se añaden con una extensión, o lanzas un segundo proceso con `pi -p --tools read,grep,find,ls` y la misma petición.
