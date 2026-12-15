// Comprueba que el mapa del repositorio no cita rutas ni órdenes que ya no existen.
// No necesita agente ni red: lee los ficheros de instrucciones y los compara con el repositorio.
//
// Uso, desde la raíz:   node scripts/comprobar-mapa.mjs [fichero ...]
// Sin argumentos revisa AGENTS.md y CLAUDE.md, si existen. Termina con código 1 si encuentra algo.
import { existsSync, readFileSync } from "node:fs";

const ficheros = process.argv.slice(2);
if (ficheros.length === 0) {
  for (const f of ["AGENTS.md", "CLAUDE.md"]) if (existsSync(f)) ficheros.push(f);
}
const scripts = JSON.parse(readFileSync("package.json", "utf8")).scripts ?? {};

// Una ruta: al menos una carpeta y una extensión (docs/plan.md), o un fichero importado con @.
const RUTA = /(?:^|[\s(`])((?:[\w.-]+\/)+[\w.-]+\.\w+)/g;
const IMPORTACION = /^@([\w./-]+)\s*$/;
const ORDEN = /npm (?:run )?([\w:-]+)/g;
const PROPIAS_DE_NPM = new Set(["install", "ci", "init", "exec", "pkg"]);

let rutas = 0;
let ordenes = 0;
const hallazgos = [];

for (const fichero of ficheros) {
  readFileSync(fichero, "utf8")
    .split("\n")
    .forEach((linea, i) => {
      const donde = `${fichero}:${i + 1}`;
      const candidatas = [...linea.matchAll(RUTA)].map((m) => m[1]);
      const importada = linea.match(IMPORTACION);
      if (importada) candidatas.push(importada[1]);
      for (const ruta of candidatas) {
        rutas++;
        if (!existsSync(ruta)) hallazgos.push(`${donde}: la ruta ${ruta} no existe`);
      }
      for (const [, nombre] of linea.matchAll(ORDEN)) {
        if (PROPIAS_DE_NPM.has(nombre)) continue;
        ordenes++;
        if (!(nombre in scripts)) {
          hallazgos.push(`${donde}: el script "${nombre}" no está en package.json`);
        }
      }
    });
}

if (hallazgos.length > 0) {
  console.error(hallazgos.join("\n"));
  process.exit(1);
}
console.log(`Mapa correcto en ${ficheros.join(", ")} (rutas comprobadas: ${rutas}; órdenes: ${ordenes}).`);
