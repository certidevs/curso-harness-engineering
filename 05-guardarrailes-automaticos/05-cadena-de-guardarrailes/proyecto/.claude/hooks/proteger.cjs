// Hook PreToolUse de Claude Code: impide editar el script de verificación del proyecto.
// Claude Code envía el evento en JSON por la entrada estándar. Salir con código 2
// bloquea la herramienta y devuelve el mensaje de stderr al agente.
const fs = require("node:fs");
const path = require("node:path");

const evento = JSON.parse(fs.readFileSync(0, "utf8"));
const raiz = process.env.CLAUDE_PROJECT_DIR || process.cwd();
const fichero = evento.tool_input && evento.tool_input.file_path;
if (fichero && path.resolve(raiz, fichero) === path.resolve(raiz, "scripts/verify.sh")) {
  console.error("No edites scripts/verify.sh; modifica src/ o test/ y ejecuta npm test.");
  process.exit(2);
}
