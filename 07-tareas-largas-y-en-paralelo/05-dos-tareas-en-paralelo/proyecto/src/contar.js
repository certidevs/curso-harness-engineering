export function contar(tareas) {
  let pendientes = 0;
  let completadas = 0;
  for (const t of tareas) {
    if (t.hecha) completadas++;
    else pendientes++;
  }
  return { pendientes, completadas };
}
