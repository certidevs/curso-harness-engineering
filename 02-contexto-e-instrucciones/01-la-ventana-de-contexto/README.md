# 2.1 La ventana de contexto como presupuesto

Lección en el campus: [2.1 La ventana de contexto como presupuesto](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/582e8efa-2f5b-463c-8381-f71a846540ea)

La práctica mide en Claude Code cómo se reparte la ventana de contexto antes y después de leer ficheros y de conectar un servidor MCP. `proyecto/` trae ese servidor ya configurado para que solo tengas que medir.

## Qué hay aquí

`proyecto/` es la plantilla con un fichero más:

- `.mcp.json`: declara el servidor remoto de documentación Context7 para Claude Code.

```json
{"mcpServers":{"context7":{"type":"http","url":"https://mcp.context7.com/mcp"}}}
```

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 02-contexto-e-instrucciones/01-la-ventana-de-contexto/proyecto ~/practicas/contexto
cd ~/practicas/contexto
claude
```

Al abrir la sesión, Claude Code pregunta si apruebas los servidores MCP del proyecto. Apruébalo solo en esta copia. Después, mide en este orden y apunta qué has hecho antes de cada medición:

1. `/context` en la sesión recién abierta: ya hay contenido, el que aporta el propio arnés.
2. Pide `Lee README.md y docs/especificacion-filtrar.md y resume el requisito de filtrado sin modificar archivos.` y vuelve a ejecutar `/context`.
3. `/mcp` para comprobar que `context7` está conectado.
4. Pide `Consulta con Context7 cómo funciona node:test y resume una función.` y mide otra vez.

Compara el reparto, no solo el total: herramientas del sistema, herramientas MCP, mensajes y espacio libre.

## Si Context7 pide una clave

Que las herramientas aparezcan en `/context` no significa que la consulta funcione. Si el servidor responde que necesita una clave de API, sigue la [guía de Context7 para Claude Code](https://context7.com/docs/clients/claude-code): explica cómo configurarla en tu equipo, fuera de los ficheros del proyecto. No escribas la clave en `.mcp.json`. Si no tienes clave, anota que la consulta no se pudo hacer y no inventes una cifra.

Cuando termines, si no vas a usar el servidor, quítalo de tu copia borrando `.mcp.json`.

## En los otros arneses

| Arnés | Dónde mirar el contexto |
|---|---|
| Codex | `/status` |
| OpenCode | La información de tokens de la sesión en su interfaz |
| Pi | El indicador de contexto en el pie de la interfaz |

La configuración de Context7 para los cuatro arneses está en `03-skills-comandos-y-herramientas/03-mcp/proyecto`.
