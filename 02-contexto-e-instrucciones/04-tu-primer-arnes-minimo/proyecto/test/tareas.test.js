import test from "node:test";
import assert from "node:assert/strict";
import { anadir, listar, hecho, limpiar } from "../src/tareas.js";

test("anadir crea una tarea pendiente", () => {
  limpiar();
  const t = anadir("comprar pan");
  assert.equal(t.titulo, "comprar pan");
  assert.equal(t.hecha, false);
});

test("listar muestra todas las tareas", () => {
  limpiar();
  anadir("una");
  anadir("dos");
  assert.equal(listar().length, 2);
});

test("hecho marca la tarea como completada", () => {
  limpiar();
  const t = anadir("tercera");
  hecho(t.id);
  assert.equal(listar()[0].hecha, true);
});

test("hecho con id inexistente lanza error", () => {
  limpiar();
  assert.throws(() => hecho(99), /no existe la tarea/);
});

test("anadir con titulo vacío lanza error", () => {
  limpiar();
  assert.throws(() => anadir("   "), /titulo/);
});

test("listar con el almacén vacío devuelve lista vacía", () => {
  limpiar();
  assert.deepEqual(listar(), []);
});

test("anadir rechaza null como título y no guarda ninguna tarea", () => {
  limpiar();
  assert.throws(() => anadir(null), /el titulo no puede estar vacío/);
  assert.equal(listar().length, 0);
});
