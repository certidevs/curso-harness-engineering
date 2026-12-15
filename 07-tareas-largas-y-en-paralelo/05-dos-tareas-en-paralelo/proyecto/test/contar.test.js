import test from "node:test";
import assert from "node:assert/strict";
import { contar } from "../src/contar.js";

test("contar un array vacío devuelve ceros", () => {
  assert.deepEqual(contar([]), { pendientes: 0, completadas: 0 });
});

test("contar distingue pendientes y completadas", () => {
  const tareas = [{ hecha: false }, { hecha: true }, { hecha: true }];
  assert.deepEqual(contar(tareas), { pendientes: 1, completadas: 2 });
});
