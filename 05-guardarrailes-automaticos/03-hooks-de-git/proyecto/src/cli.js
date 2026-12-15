import { anadir, listar, hecho } from "./tareas.js";

const [comando, ...resto] = process.argv.slice(2);

switch (comando) {
  case "anadir":
    anadir(resto.join(" "));
    console.log("tarea añadida");
    break;
  case "listar":
    for (const t of listar()) {
      console.log(
        `${t.id}. ${t.titulo} ${t.hecha ? "[hecha]" : "[pendiente]"}`,
      );
    }
    break;
  case "hecho":
    hecho(resto[0]);
    console.log("tarea completada");
    break;
  default:
    console.error(`comando desconocido: ${comando ?? "(ninguno)"}`);
    process.exit(1);
}
