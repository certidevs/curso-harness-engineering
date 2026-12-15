# Criterios comprobables de filtrar

La especificación (`docs/especificacion-filtrar.md`) convertida en criterios que se pueden observar sin interpretar, cada uno con la prueba que lo comprueba. Las pruebas están en `04-especificaciones-y-pruebas/04-ciclo-rojo-verde/proyecto/test/filtrar.test.js`.

## Criterios

| N.º | Orden | Resultado observable | Prueba |
|---|---|---|---|
| 1 | `node src/cli.js filtrar --estado pendiente` | Muestra solo las tareas con `hecha: false` | `filtrar --estado pendiente devuelve solo las pendientes` |
| 2 | `node src/cli.js filtrar --estado hecha` | Muestra solo las tareas con `hecha: true` | `filtrar --estado hecha devuelve solo las completadas` |
| 3 | `node src/cli.js filtrar` | Escribe `faltan --estado` en la salida de error y termina con un código distinto de 0 | `filtrar sin estado explica qué falta` |
| 4 | `node src/cli.js filtrar --estado otra-cosa` | Falla con el mensaje `estado no válido` | `filtrar con estado desconocido falla con el mensaje de la especificación` |
| 5 | Cualquiera de las dos primeras | Cada línea sigue el formato de `listar`: `2. pagar la luz [pendiente]` | `filtrar imprime cada tarea con el formato de listar` |

## Condiciones de terminado

- `npm test` en verde, con al menos una prueba por cada criterio.
- No se añaden dependencias.
- No se modifican `scripts/check.sh` ni `scripts/verify.sh`.

## Lo que la especificación no dice

Conviene anotarlo antes de delegar, porque el agente lo decidirá por su cuenta si nadie lo hace:

- Qué hace `filtrar --estado pendiente` con la lista vacía: lo razonable es no imprimir nada y terminar con 0.
- Si el estado distingue mayúsculas (`Pendiente`): la especificación no lo dice; la implementación de referencia lo trata como no válido.
- Si se aceptan otras formas (`--estado=pendiente`): tampoco lo dice; la referencia no las acepta.

## La versión vaga y la comprobable

```text
Vaga:    añade filtros al CLI.
Comprobable:
  - `node src/cli.js filtrar --estado pendiente` muestra solo tareas pendientes.
  - Sin `--estado`, el comando informa de que falta y termina con error.
  - No se añaden dependencias nuevas.
  - Verificación: `npm test` en verde, con pruebas para los criterios.
```
