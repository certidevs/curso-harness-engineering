# 1.5 Claude Code, Codex, OpenCode y Pi

Lección en el campus: [1.5 Claude Code, Codex, OpenCode y Pi](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/da0a6710-054f-41c2-8a81-c51ea1bdf104)

Los cuatro arneses comparten el bucle, pero no la configuración. Aquí tienes la tabla de equivalencias que usa el resto del curso y un script que hace la misma pregunta a todos los que tengas instalados.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `equivalencias.md` | Dónde vive cada pieza (instrucciones, permisos, hooks, skills, comandos, MCP, subagentes, modo sin interfaz) en cada arnés. |
| `preguntar-a-los-cuatro.sh` | Lanza sin interfaz la pregunta de la práctica en Claude Code, Codex, OpenCode y Pi, en modo de solo lectura, y guarda cada respuesta. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/cuatro
cd ~/practicas/cuatro
sh "$CURSO/01-del-modelo-al-agente/05-claude-code-codex-opencode-y-pi/preguntar-a-los-cuatro.sh"
```

El script salta los arneses que no tengas y deja las respuestas en `/tmp/respuestas-arneses/` (`claude.txt`, `codex.txt`, `opencode.txt`, `pi.txt`). Todas deberían señalar `npm test` y el ejecutor de pruebas de Node. Al final muestra `git status --short`, que debe salir vacío.

Si prefieres hacerlo como en la lección, abre cada arnés en la copia (`claude`, `codex`, `opencode`, `pi`) y escribe:

```text
Lee package.json y dime qué comando ejecuta las pruebas. No modifiques archivos.
```

En modo interactivo verás además qué herramienta usa cada uno para leer el fichero y si pide permiso.

## Antes de ejecutarlo

Cada arnés necesita su cuenta o su proveedor configurado (lo indica el README de la raíz). La primera vez, Claude Code y Codex pueden pedirte que confíes en la carpeta: hazlo solo en tu copia de práctica.
