import test from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { spawnSync } from "node:child_process";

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
