# 3.1 Skills: conocimiento que se carga cuando hace falta

Lección en el campus: [3.1 Skills: conocimiento que se carga cuando hace falta](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/a82fd1f3-a9f6-494b-b63d-47f6ada17c2c)

Una skill empaqueta un procedimiento que el agente carga solo cuando lo necesita. Esta carpeta trae la skill `nueva-funcionalidad` de la lección, que obliga a especificar, ver una prueba en rojo y terminar con `npm run check`, en las rutas que descubren los cuatro arneses.

## Qué hay aquí

`proyecto/` es `tareas` con `filtrar` y los guardarraíles (`npm run check`), que es el estado del que parte la lección, más la skill:

| Ruta | Qué arnés la descubre |
|---|---|
| `.claude/skills/nueva-funcionalidad/SKILL.md` | Claude Code (y OpenCode, por compatibilidad) |
| `.agents/skills/nueva-funcionalidad/SKILL.md` | Codex, OpenCode y Pi |

Los dos ficheros son idénticos. Si cambias uno, cambia el otro: OpenCode ve ambos y carga el de `.agents/skills/`.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 03-skills-comandos-y-herramientas/01-skills/proyecto ~/practicas/skills
cd ~/practicas/skills
npm run check
```

Abre tu agente en la copia y pide:

```text
Usa la skill nueva-funcionalidad para añadir una opción que permita filtrar tareas por texto. Antes comprueba el comportamiento actual y propón un criterio que todavía no exista. Muestra la prueba roja antes de implementar y después ejecuta npm run check.
```

Cómo invocarla de forma explícita si el agente no la elige solo:

| Arnés | Invocación |
|---|---|
| Claude Code | `/nueva-funcionalidad` |
| Codex | `$nueva-funcionalidad` |
| OpenCode | Pide "usa la skill nueva-funcionalidad"; el agente la carga con su herramienta `skill` |
| Pi | `/skill:nueva-funcionalidad` |

## Qué revisar al terminar

- Que el agente cargó la skill (lo indica la sesión).
- Que hubo una prueba roja por el comportamiento ausente, no por un error de escritura en la prueba.
- `npm run check` en verde ejecutado por ti, y `git diff` revisado.

En la ejecución de la lección, tres de las cuatro pruebas nuevas fallaban antes de implementar y la cuarta ya pasaba: una prueba que nunca falla no demuestra nada sobre el cambio.
