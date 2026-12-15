import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";

const cli = resolve("src/cli.js");

test("el CLI ordena por título y cuenta por estado", () => {
  const dir = mkdtempSync(join(tmpdir(), "tareas-"));
  const ejecutar = (...args) =>
    spawnSync(process.execPath, [cli, ...args], { cwd: dir, encoding: "utf8" });
  try {
    ejecutar("anadir", "Zumo");
    ejecutar("anadir", "Árbol");
    ejecutar("hecho", "1");
    assert.equal(ejecutar("ordenar").stdout.trim(), "2. Árbol [pendiente]\n1. Zumo [hecha]");
    assert.equal(ejecutar("contar").stdout.trim(), "pendientes: 1, completadas: 1");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
