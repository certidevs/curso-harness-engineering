import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";
import { anadir, limpiar } from "../src/tareas.js";
import { buscar } from "../src/buscar.js";

const cli = resolve("src/cli.js");

test("buscar encuentra tareas por parte del título sin distinguir mayúsculas", () => {
  limpiar();
  anadir("Comprar pan");
  anadir("pagar la luz");
  const r = buscar("PAN");
  assert.equal(r.length, 1);
  assert.equal(r[0].titulo, "Comprar pan");
});

test("buscar devuelve una lista vacía si nada coincide", () => {
  limpiar();
  anadir("comprar pan");
  assert.deepEqual(buscar("leche"), []);
});

test("buscar sin texto falla con un mensaje claro", () => {
  limpiar();
  assert.throws(() => buscar("  "), /falta el texto que buscar/);
});

test("el CLI imprime los resultados de buscar con el formato de listar", () => {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  try {
    const ejecutar = (...args) =>
      spawnSync(process.execPath, [cli, ...args], {
        cwd: dir,
        encoding: "utf8",
      });
    ejecutar("anadir", "comprar pan");
    ejecutar("anadir", "pagar la luz");
    const resultado = ejecutar("buscar", "pan");
    assert.equal(resultado.status, 0);
    assert.equal(resultado.stdout.trim(), "1. comprar pan [pendiente]");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
