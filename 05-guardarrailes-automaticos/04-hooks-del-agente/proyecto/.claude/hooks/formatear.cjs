// Hook PostToolUse de Claude Code: formatea con Prettier cada fichero JavaScript editado.
// Si Prettier falla, sale con código 2 para que el agente vea el error y lo corrija.
const fs = require("node:fs");
const path = require("node:path");
const { spawnSync } = require("node:child_process");

const evento = JSON.parse(fs.readFileSync(0, "utf8"));
const fichero = evento.tool_input && evento.tool_input.file_path;
if (fichero && /\.(js|cjs|mjs)$/.test(fichero)) {
  const raiz = process.env.CLAUDE_PROJECT_DIR || process.cwd();
  const resultado = spawnSync(
    "npx",
    ["--no-install", "prettier", "--write", path.resolve(raiz, fichero)],
    { cwd: raiz, encoding: "utf8" },
  );
  if (resultado.status !== 0) {
    console.error("No se pudo formatear el fichero. Ejecuta npm run format y revisa el error.");
    console.error(resultado.stderr || resultado.error || "Error desconocido");
    process.exit(2);
  }
}
