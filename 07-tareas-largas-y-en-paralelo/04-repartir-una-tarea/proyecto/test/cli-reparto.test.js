import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";

const cli = resolve("src/cli.js");

function enDirectorioTemporal(prueba) {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  const ejecutar = (...args) =>
    spawnSync(process.execPath, [cli, ...args], { cwd: dir, encoding: "utf8" });
  try {
    prueba(dir, ejecutar);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
}

test("el CLI importa un JSON y exporta las tareas a CSV", () => {
  enDirectorioTemporal((dir, ejecutar) => {
    const fichero = join(dir, "entrada.json");
    writeFileSync(
      fichero,
      JSON.stringify([
        { titulo: "comprar pan", hecha: false },
        { titulo: "pagar la luz", hecha: true },
      ]),
    );
    const importado = ejecutar("importar", fichero);
    assert.equal(importado.status, 0);
    assert.equal(importado.stdout.trim(), "2 tareas importadas");
    const exportado = ejecutar("exportar");
    assert.equal(exportado.stdout.trim(), "titulo,hecha\ncomprar pan,false\npagar la luz,true");
  });
});

test("el CLI no importa nada si el JSON tiene una tarea mal formada", () => {
  enDirectorioTemporal((dir, ejecutar) => {
    const fichero = join(dir, "entrada.json");
    writeFileSync(fichero, JSON.stringify([{ titulo: "bien", hecha: false }, { hecha: true }]));
    const resultado = ejecutar("importar", fichero);
    assert.notEqual(resultado.status, 0);
    assert.match(resultado.stderr, /la tarea 2 no tiene titulo/);
    assert.equal(ejecutar("listar").stdout, "");
  });
});
