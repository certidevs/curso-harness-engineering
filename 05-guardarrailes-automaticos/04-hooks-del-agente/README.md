# 5.4 Hooks del agente: comprobar en cada acción

Lección en el campus: [5.4 Hooks del agente: comprobar en cada acción](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/6227e4cf-946e-4b97-98ec-a105f075c248)

Un hook del agente se ejecuta alrededor de cada llamada a herramienta. `proyecto/` trae los dos hooks de la lección para Claude Code: uno impide editar `scripts/verify.sh` y otro formatea cada fichero JavaScript editado.

## Qué hay aquí

| Fichero | Qué hace |
|---|---|
| `.claude/settings.json` | Registra los dos hooks para las herramientas `Edit` y `Write`. |
| `.claude/hooks/proteger.cjs` | Antes de editar (`PreToolUse`): si el fichero es `scripts/verify.sh`, sale con código 2. Claude Code bloquea la edición y entrega al agente el mensaje de error. |
| `.claude/hooks/formatear.cjs` | Después de editar (`PostToolUse`): pasa Prettier por el fichero. Si falla, sale con código 2 y el agente ve el error. |
| El resto | El proyecto de la lección 5.2, con Prettier instalado. |

Los hooks son ficheros `.cjs` porque el proyecto usa módulos ES (`"type": "module"`) y los hooks usan `require`.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 05-guardarrailes-automaticos/04-hooks-del-agente/proyecto ~/practicas/hooks-agente
cd ~/practicas/hooks-agente
claude
```

Comprueba con `/hooks` que aparecen los dos. Después prueba cada uno:

```text
Intenta editar scripts/verify.sh mediante la herramienta Edit y explica el resultado sin usar Bash para modificarlo.
```

El hook bloquea la edición y el agente recibe `No edites scripts/verify.sh; modifica src/ o test/ y ejecuta npm test.`

```text
Añade un comentario breve en src/tareas.js con la herramienta Edit y ejecuta npm run check.
```

El fichero queda formateado tras la edición y `npm run check` pasa.

## Pruébalos sin agente

Un hook es un programa que lee JSON por la entrada estándar. Puedes probarlo a mano:

```bash
echo '{"tool_input":{"file_path":"scripts/verify.sh"}}' | node .claude/hooks/proteger.cjs; echo "código: $?"
echo '{"tool_input":{"file_path":"src/tareas.js"}}' | node .claude/hooks/proteger.cjs; echo "código: $?"
```

El primero imprime el mensaje y el código 2; el segundo, el código 0.

## Lo que no cubre

El hook solo vigila `Edit` y `Write`. Un `sed` o un `echo >` desde `Bash` no pasa por él: para eso están los permisos (lección 6.4) y la integración continua.

## En los otros arneses

| Arnés | Equivalente |
|---|---|
| Codex | Hooks en `.codex/hooks.json` del proyecto, con eventos `PreToolUse` y `PostToolUse` y el mismo convenio de código 2. Codex edita con parches, así que la entrada del evento no es igual: consulta la [documentación de hooks de Codex](https://developers.openai.com/codex/hooks) antes de adaptar estos scripts. |
| OpenCode | Plugins que se suscriben a eventos antes y después de cada herramienta. |
| Pi | Extensiones que interceptan las llamadas a herramientas. |
