import test from "node:test";
import assert from "node:assert/strict";
import { ordenar } from "../src/orden.js";

test("ordenar un array vacío devuelve un array vacío", () => {
  assert.deepEqual(ordenar([]), []);
});

test("ordenar sigue el orden alfabético español sin mutar el original", () => {
  const entrada = [{ titulo: "Zumo" }, { titulo: "Ñandú" }, { titulo: "árbol" }, { titulo: "Nube" }];
  const salida = ordenar(entrada);
  assert.deepEqual(
    salida.map((t) => t.titulo),
    ["árbol", "Nube", "Ñandú", "Zumo"],
  );
  assert.equal(entrada[0].titulo, "Zumo");
  assert.notEqual(salida, entrada);
});
