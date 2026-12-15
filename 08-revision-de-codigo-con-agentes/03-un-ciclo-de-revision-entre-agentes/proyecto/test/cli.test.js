import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";

const cli = resolve("src/cli.js");

function ejecutar(...args) {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  try {
    return spawnSync(process.execPath, [cli, ...args], {
      cwd: dir,
      encoding: "utf8",
    });
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
}

test("un comando desconocido falla y nombra el comando rechazado", () => {
  const r = ejecutar("borrar");
  assert.equal(r.status, 1);
  assert.match(r.stderr, /comando desconocido: borrar/);
});

test("sin comando, el error dice que falta", () => {
  const r = ejecutar();
  assert.equal(r.status, 1);
  assert.match(r.stderr, /falta el comando/);
});

test("los dos errores se distinguen", () => {
  assert.notEqual(ejecutar("borrar").stderr, ejecutar().stderr);
});
