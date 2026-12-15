import test from "node:test";
import assert from "node:assert/strict";
import { importar } from "../src/importar.js";

test("importar devuelve las tareas de un JSON válido", () => {
  const texto = JSON.stringify([
    { titulo: " comprar pan ", hecha: false },
    { titulo: "pagar la luz", hecha: true },
  ]);
  assert.deepEqual(importar(texto), [
    { titulo: "comprar pan", hecha: false },
    { titulo: "pagar la luz", hecha: true },
  ]);
});

test("importar rechaza un texto que no es JSON", () => {
  assert.throws(() => importar("{no es json"), /el JSON no es válido/);
});

test("importar rechaza un JSON que no es una lista", () => {
  assert.throws(() => importar('{"titulo":"suelta"}'), /se esperaba una lista de tareas/);
});

test("importar indica qué tarea no tiene titulo", () => {
  const texto = JSON.stringify([{ titulo: "bien", hecha: false }, { hecha: true }]);
  assert.throws(() => importar(texto), /la tarea 2 no tiene titulo/);
});

test("importar exige que hecha sea booleano", () => {
  const texto = JSON.stringify([{ titulo: "comprar pan", hecha: "no" }]);
  assert.throws(() => importar(texto), /la tarea 1 no tiene hecha/);
});
