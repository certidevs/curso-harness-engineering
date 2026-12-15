import fs from "node:fs";
import path from "node:path";

// Almacén de tareas del repositorio de práctica, persistido en tareas.json.
const FICHERO = path.join(process.cwd(), "tareas.json");

function leer() {
  if (!fs.existsSync(FICHERO)) return [];
  return JSON.parse(fs.readFileSync(FICHERO, "utf8"));
}

function guardar(tareas) {
  fs.writeFileSync(FICHERO, JSON.stringify(tareas, null, 2));
}

export function anadir(titulo) {
  if (typeof titulo !== "string" || titulo.trim() === "") {
    throw new Error("el titulo no puede estar vacío");
  }
  const tareas = leer();
  const tarea = { id: tareas.length + 1, titulo: titulo.trim(), hecha: false };
  tareas.push(tarea);
  guardar(tareas);
  return tarea;
}

export function listar() {
  return leer();
}

export function hecho(id) {
  const tareas = leer();
  const tarea = tareas.find((t) => t.id === Number(id));
  if (!tarea) throw new Error(`no existe la tarea ${id}`);
  tarea.hecha = true;
  guardar(tareas);
  return tarea;
}

export function limpiar() {
  if (fs.existsSync(FICHERO)) fs.rmSync(FICHERO);
}
