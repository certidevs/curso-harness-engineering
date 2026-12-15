import { anadir, listar, hecho } from "./tareas.js";
import { filtrar } from "./filtrar.js";
import { buscar } from "./buscar.js";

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
  case "filtrar": {
    const i = resto.indexOf("--estado");
    const estado = i >= 0 ? resto[i + 1] : undefined;
    try {
      imprimir(filtrar(estado));
    } catch (error) {
      console.error(error.message);
      process.exit(1);
    }
    break;
  }
  case "buscar":
    try {
      imprimir(buscar(resto.join(" ")));
    } catch (error) {
      console.error(error.message);
      process.exit(1);
    }
    break;
  default:
    console.error(`comando desconocido: ${comando ?? "(ninguno)"}`);
    process.exit(1);
}
