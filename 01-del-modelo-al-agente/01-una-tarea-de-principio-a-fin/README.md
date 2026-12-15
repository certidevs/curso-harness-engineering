# 1.1 Una tarea de principio a fin con su arnés

Lección en el campus: [1.1 Una tarea de principio a fin con su arnés](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/4df3a9a0-0a40-412b-81e5-0e004aeb4086)

En la lección delegas una tarea pequeña y la das por buena solo cuando una señal lo demuestra. Esta carpeta trae el resultado de la sesión que aparece en ella: a `tareas` se le pidió un comando `buscar` con sus pruebas, comprobado con `npm run check`.

## Qué hay aquí

`proyecto/` es `tareas` con `filtrar`, el lint y el comando nuevo `buscar`:

| Fichero | Qué aporta |
|---|---|
| `src/buscar.js` | Devuelve las tareas cuyo título contiene un texto, sin distinguir mayúsculas. |
| `src/cli.js` | Conecta `buscar` al CLI y comparte la función `imprimir` con `listar` y `filtrar`. |
| `test/buscar.test.js` | Las cuatro pruebas nuevas: coincidencia, lista vacía, texto vacío y salida del CLI. |

## La señal de la plantilla

Es la práctica de la lección. Desde la raíz del clon:

```bash
cd plantilla
npm test
```

La salida es TAP y termina con `# pass 6` y `# fail 0`: seis pruebas aprobadas. El script `test` de `package.json` explica qué ejecuta `npm test`: el ejecutor de pruebas de Node sobre `test/*.test.js`.

## El resultado de la tarea delegada

```bash
sh herramientas/copia-de-trabajo.sh 01-del-modelo-al-agente/01-una-tarea-de-principio-a-fin/proyecto ~/practicas/buscar
cd ~/practicas/buscar
npm run check
node src/cli.js anadir "comprar pan"
node src/cli.js anadir "pagar la luz"
node src/cli.js buscar PAN
```

`npm run check` pasa el lint, el formato y 15 pruebas, cuatro de ellas de `buscar`. La última orden imprime `1. comprar pan [pendiente]`.

## Repetir la sesión con tu agente

La petición de la lección fue:

```text
Añade un comando buscar que filtre las tareas por texto, con sus pruebas, y comprueba el cambio con npm run check.
```

Para lanzarla tú, parte de un proyecto con `filtrar` y `npm run check` pero sin `buscar`, por ejemplo el de la lección 3.1:

```bash
sh herramientas/copia-de-trabajo.sh 03-skills-comandos-y-herramientas/01-skills/proyecto ~/practicas/buscar-con-agente
cd ~/practicas/buscar-con-agente
```

Abre ahí tu agente (`claude`, `codex`, `opencode` o `pi`) y pega la petición. Cuando termine, haz lo que su resumen no demuestra: lee `git diff`, ejecuta tú `npm run check` y prueba el comando desde el CLI. Después compara su versión con `proyecto/src/buscar.js` de esta carpeta. Las dos implementaciones serán distintas; lo que tiene que coincidir es el comportamiento que comprueban las pruebas.
