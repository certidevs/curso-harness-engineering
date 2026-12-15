import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";
import { anadir, hecho, limpiar } from "../src/tareas.js";
import { filtrar } from "../src/filtrar.js";

const cli = resolve("src/cli.js");

test("filtrar sin estado explica qué falta", () => {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  try {
    const resultado = spawnSync(process.execPath, [cli, "filtrar"], {
      cwd: dir,
      encoding: "utf8",
    });
    assert.notEqual(resultado.status, 0);
    assert.match(resultado.stderr, /faltan --estado/);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("filtrar --estado pendiente devuelve solo las pendientes", () => {
  limpiar();
  const a = anadir("una");
  anadir("dos");
  hecho(a.id);
  const r = filtrar("pendiente");
  assert.equal(r.length, 1);
  assert.equal(r[0].titulo, "dos");
});

test("filtrar --estado hecha devuelve solo las completadas", () => {
  limpiar();
  const a = anadir("una");
  anadir("dos");
  hecho(a.id);
  const r = filtrar("hecha");
  assert.equal(r.length, 1);
  assert.equal(r[0].titulo, "una");
});

test("filtrar con estado desconocido falla con el mensaje de la especificación", () => {
  limpiar();
  assert.throws(() => filtrar("otra-cosa"), /estado no válido/);
});

test("filtrar imprime cada tarea con el formato de listar", () => {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  try {
    const ejecutar = (...args) =>
      spawnSync(process.execPath, [cli, ...args], {
        cwd: dir,
        encoding: "utf8",
      });
    ejecutar("anadir", "comprar pan");
    ejecutar("anadir", "pagar la luz");
    ejecutar("hecho", "1");
    const resultado = ejecutar("filtrar", "--estado", "pendiente");
    assert.equal(resultado.status, 0);
    assert.equal(resultado.stdout.trim(), "2. pagar la luz [pendiente]");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
