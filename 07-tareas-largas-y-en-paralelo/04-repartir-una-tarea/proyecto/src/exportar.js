// Convierte tareas en texto CSV con cabecera. Contrato en docs/reparto.md.
function campo(valor) {
  const texto = String(valor);
  return /[",\n\r]/.test(texto) ? `"${texto.replaceAll('"', '""')}"` : texto;
}

export function exportar(tareas) {
  const lineas = ["titulo,hecha"];
  for (const t of tareas) {
    lineas.push(`${campo(t.titulo)},${t.hecha ? "true" : "false"}`);
  }
  return lineas.join("\n");
}
