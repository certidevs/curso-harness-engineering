import test from "node:test";
import assert from "node:assert/strict";
import { exportar } from "../src/exportar.js";

test("exportar una lista vacía devuelve solo la cabecera", () => {
  assert.equal(exportar([]), "titulo,hecha");
});

test("exportar escribe una línea por tarea", () => {
  const csv = exportar([
    { titulo: "comprar pan", hecha: false },
    { titulo: "pagar la luz", hecha: true },
  ]);
  assert.equal(csv, "titulo,hecha\ncomprar pan,false\npagar la luz,true");
});

test("exportar entrecomilla los títulos con comas o comillas", () => {
  const csv = exportar([
    { titulo: "pan, leche y huevos", hecha: false },
    { titulo: 'llamar a "la gestoría"', hecha: true },
  ]);
  assert.equal(
    csv,
    'titulo,hecha\n"pan, leche y huevos",false\n"llamar a ""la gestoría""",true',
  );
});
