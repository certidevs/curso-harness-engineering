import { readFileSync } from "node:fs";
import { anadir, listar, hecho } from "./tareas.js";
import { importar } from "./importar.js";
import { exportar } from "./exportar.js";

const [comando, ...resto] = process.argv.slice(2);

function imprimir(lista) {
  for (const t of lista) {
    console.log(`${t.id}. ${t.titulo} ${t.hecha ? "[hecha]" : "[pendiente]"}`);
  }
}

function fallar(error) {
  console.error(error.message);
  process.exit(1);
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
  case "importar": {
    if (!resto[0]) fallar(new Error("falta el fichero que importar"));
    try {
      const tareas = importar(readFileSync(resto[0], "utf8"));
      for (const t of tareas) {
        const nueva = anadir(t.titulo);
        if (t.hecha) hecho(nueva.id);
      }
      console.log(`${tareas.length} tareas importadas`);
    } catch (error) {
      fallar(error);
    }
    break;
  }
  case "exportar":
    console.log(exportar(listar()));
    break;
  default:
    console.error(`comando desconocido: ${comando ?? "(ninguno)"}`);
    process.exit(1);
}
