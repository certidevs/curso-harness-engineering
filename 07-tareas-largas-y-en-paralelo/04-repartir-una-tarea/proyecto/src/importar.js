// Convierte texto JSON en tareas { titulo, hecha }. Contrato en docs/reparto.md.
export function importar(texto) {
  let datos;
  try {
    datos = JSON.parse(texto);
  } catch {
    throw new Error("el JSON no es válido");
  }
  if (!Array.isArray(datos)) {
    throw new Error("se esperaba una lista de tareas");
  }
  return datos.map((tarea, i) => {
    const n = i + 1;
    if (tarea === null || typeof tarea !== "object") {
      throw new Error(`la tarea ${n} no es un objeto`);
    }
    if (typeof tarea.titulo !== "string" || tarea.titulo.trim() === "") {
      throw new Error(`la tarea ${n} no tiene titulo`);
    }
    if (typeof tarea.hecha !== "boolean") {
      throw new Error(`la tarea ${n} no tiene hecha`);
    }
    return { titulo: tarea.titulo.trim(), hecha: tarea.hecha };
  });
}
