# 3.3 MCP y herramientas externas

Lección en el campus: [3.3 MCP y herramientas externas](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/73ca5e05-962f-4f8d-8055-50eaa24c4405)

MCP conecta al agente con herramientas y fuentes externas. Esta carpeta trae el servidor de documentación Context7 de la práctica configurado en el proyecto para los cuatro arneses.

## Qué hay aquí

`proyecto/` es `tareas` con `filtrar` y `npm run check`, más la configuración del servidor:

| Fichero | Arnés | Cómo comprobar que está conectado |
|---|---|---|
| `opencode.json` | OpenCode | `opencode mcp list`, o `/mcps` en la sesión |
| `.mcp.json` | Claude Code | `claude mcp list`, o `/mcp` en la sesión |
| `.codex/config.toml` | Codex | `/mcp` en la sesión |
| `.pi/mcp.json` | Pi | `pi mcp list`, o `/mcp` en la sesión |

Los cuatro declaran el mismo servidor remoto, `https://mcp.context7.com/mcp`, sin credenciales. Codex y Pi solo leen la configuración de proyecto si confías en la carpeta, y Claude Code te pide aprobar los servidores de `.mcp.json` la primera vez.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 03-skills-comandos-y-herramientas/03-mcp/proyecto ~/practicas/mcp
cd ~/practicas/mcp
opencode mcp list
```

Después, en la sesión del arnés que uses:

```text
Usa el servidor de documentación para buscar cómo funciona el ejecutor de pruebas de Node.js y resume solo lo necesario para este proyecto, con la fuente.
```

Comprueba en la sesión qué herramienta del servidor se llamó y abre el enlace que devuelve antes de fiarte del resumen.

## Si no conecta o pide autenticación

Un servidor configurado no es un servidor conectado. Si el listado indica un error, revisa la red y la URL. Si pide una clave, configúrala en tu equipo siguiendo la [documentación de Context7](https://context7.com/docs), nunca en estos ficheros: forman parte del repositorio y se comparten con quien lo clone.

Si el proyecto no necesita el servidor, no lo dejes configurado: cada servidor añade definiciones de herramientas al contexto.
