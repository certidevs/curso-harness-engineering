import { anadir, listar, hecho } from "./tareas.js";
import { ordenar } from "./orden.js";
import { contar } from "./contar.js";

const [comando, ...resto] = process.argv.slice(2);

function imprimir(lista) {
  for (const t of lista) {
    console.log(`${t.id}. ${t.titulo} ${t.hecha ? "[hecha]" : "[pendiente]"}`);
  }
}

switch (comando) {
  case "anadir":
    anadir(resto.join(" "));
    console.log("tarea añadida");
    break;
  case "listar":
    imprimir(listar());
    break;
  case "hecho":
    hecho(resto[0]);
    console.log("tarea completada");
    break;
  case "ordenar":
    imprimir(ordenar(listar()));
    break;
  case "contar": {
    const { pendientes, completadas } = contar(listar());
    console.log(`pendientes: ${pendientes}, completadas: ${completadas}`);
    break;
  }
  default:
    console.error(`comando desconocido: ${comando ?? "(ninguno)"}`);
    process.exit(1);
}
