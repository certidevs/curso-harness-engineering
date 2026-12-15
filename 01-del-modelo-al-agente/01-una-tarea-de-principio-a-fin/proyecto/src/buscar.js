import { listar } from "./tareas.js";

export function buscar(texto) {
  if (typeof texto !== "string" || texto.trim() === "") {
    throw new Error("falta el texto que buscar");
  }
  const consulta = texto.trim().toLocaleLowerCase("es");
  return listar().filter((t) =>
    t.titulo.toLocaleLowerCase("es").includes(consulta),
  );
}
