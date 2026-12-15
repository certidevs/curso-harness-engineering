export function ordenar(tareas) {
  return [...tareas].sort((a, b) => a.titulo.localeCompare(b.titulo, "es"));
}
