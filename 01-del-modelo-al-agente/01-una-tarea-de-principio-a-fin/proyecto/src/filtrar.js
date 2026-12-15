import { listar } from "./tareas.js";

const ESTADOS = ["pendiente", "hecha"];

export function filtrar(estado) {
  if (!estado) throw new Error("faltan --estado");
  if (!ESTADOS.includes(estado)) throw new Error("estado no válido");
  return listar().filter((t) => (estado === "hecha" ? t.hecha : !t.hecha));
}
