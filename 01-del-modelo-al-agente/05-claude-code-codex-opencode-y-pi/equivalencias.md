# Equivalencias entre Claude Code, Codex, OpenCode y Pi

Dónde vive cada pieza del arnés en cada herramienta. Las rutas son de proyecto salvo que se indique lo contrario. Es un mapa para orientarse: los formatos no son intercambiables y conviene consultar la documentación de cada arnés antes de copiar una configuración de uno a otro.

| Pieza | Claude Code | Codex | OpenCode | Pi |
|---|---|---|---|---|
| Instrucciones | `CLAUDE.md`, que puede importar `@AGENTS.md` | `AGENTS.md` (y `AGENTS.override.md`) | `AGENTS.md` | `AGENTS.md` o `CLAUDE.md` |
| Ajustes del proyecto | `.claude/settings.json` | `.codex/config.toml` (proyectos de confianza) | `opencode.json` | `.pi/settings.json` |
| Permisos | Listas `allow`, `ask` y `deny` con patrones de herramienta | `approval_policy` y `sandbox_mode` | Reglas ordenadas por acción, recurso y efecto; decide la última que coincide | Herramientas activas con `--tools`; confirmaciones con extensiones; aislamiento externo |
| Hooks o extensiones | Hooks de ciclo de vida en `settings.json` | Hooks de ciclo de vida | Plugins con eventos | Extensiones con eventos |
| Skills | `.claude/skills/<nombre>/SKILL.md` | `.agents/skills/<nombre>/SKILL.md` | `.opencode/skills/`, y también `.claude/skills/` y `.agents/skills/` | `.pi/skills/` y `.agents/skills/` |
| Comandos reutilizables | `.claude/commands/<nombre>.md` o una skill | Una skill | `.opencode/commands/<nombre>.md` | `.pi/prompts/<nombre>.md` |
| MCP | `.mcp.json` | `[mcp_servers.<nombre>]` en `.codex/config.toml` | `mcp.servers` en `opencode.json` | `.pi/mcp.json` |
| Subagentes | `.claude/agents/<nombre>.md` | Integrados y configurables | `.opencode/agents/<nombre>.md` | Extensión o procesos externos |
| Sin interfaz | `claude -p` | `codex exec` | `opencode run` | `pi -p` |
| GitHub | Acción oficial de Claude Code | `openai/codex-action` | `opencode run` en un workflow | `pi -p` en un workflow propio |

Lo que no se comparte aunque compartas `AGENTS.md`: los permisos. Una regla en `.claude/settings.json` no limita a Codex, OpenCode ni Pi; cada arnés necesita la suya. Las carpetas de las lecciones 3.1 a 3.4 y 6.4 traen la configuración de cada pieza para los cuatro.
