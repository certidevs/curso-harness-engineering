# 3.2 Comandos y prompts reutilizables

Lección en el campus: [3.2 Comandos y prompts reutilizables](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/7aca883c-380b-4c05-97f6-69c6d9619fdf)

Un comando guarda una petición que se repite y la lanzas con un argumento. Esta carpeta trae `/revisa-diff`, el comando de revisión de la lección, en el formato de cada arnés.

## Qué hay aquí

`proyecto/` es `tareas` con `filtrar` y `npm run check`, más el comando:

| Ruta | Arnés | Cómo se invoca |
|---|---|---|
| `.opencode/commands/revisa-diff.md` | OpenCode | `/revisa-diff salida de la CLI` |
| `.claude/commands/revisa-diff.md` | Claude Code | `/revisa-diff salida de la CLI` |
| `.pi/prompts/revisa-diff.md` | Pi | `/revisa-diff salida de la CLI` |
| `.agents/skills/revisa-diff/SKILL.md` | Codex, que reutiliza peticiones como skills | `$revisa-diff` seguido del foco |

En los tres primeros, `$ARGUMENTS` se sustituye por el texto que escribes tras el comando. Codex no tiene comandos de proyecto equivalentes y recomienda skills; OpenCode y Pi también verán esa skill, además de su comando.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 03-skills-comandos-y-herramientas/02-comandos-reutilizables/proyecto ~/practicas/comandos
cd ~/practicas/comandos
```

Haz un cambio pequeño y reversible para que haya algo que revisar. El de la lección cambia el mensaje de `anadir` en `src/cli.js`: sustituye `tarea añadida` por `tarea guardada`. Comprueba el diff con `git diff` y lanza el comando en tu arnés:

```text
/revisa-diff salida de la CLI
```

La respuesta debe delimitar qué cambios ha revisado y dar, para cada hallazgo, archivo, ubicación, consecuencia y cómo comprobarlo. En la ejecución de la lección señaló que las pruebas no comprueban la salida del CLI. Deshaz el cambio con `git checkout -- src/cli.js`.

## Un límite que el comando no pone

"No modifiques archivos" es una instrucción, no un permiso. Para que la revisión sea de solo lectura de verdad, lanza el comando con un agente sin permisos de edición: el agente `plan` en OpenCode, `--tools read,grep,find,ls` en Pi, o el subagente revisor de la lección 3.4.
