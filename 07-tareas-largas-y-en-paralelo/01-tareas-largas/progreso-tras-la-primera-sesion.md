# Progreso

Estado: prueba del primer comportamiento preparada y en rojo; `filtrar` sin implementar.
Prueba: sh scripts/iniciar.sh (ejecuta `npm test`).
Bloqueos: ninguno conocido.

## Resultado real

- Añadida `test/filtrar.test.js` con el caso `filtrar --estado pendiente`: ejecuta el CLI de principio a fin en un directorio temporal, con dos tareas de ejemplo.
- `npm test`: 6 superadas y 1 fallida, la nueva. Error: `comando desconocido: filtrar`. Es el fallo esperado antes de implementar.
- Casilla "Filtrar tareas pendientes" del plan: sin marcar, porque el comando aún no se ha ejecutado con éxito de principio a fin.

## Queda

1. Implementar `filtrar --estado pendiente` en `src/cli.js`, con la misma línea de salida que `listar`, y ver la prueba en verde. Ejecutar también el comando a mano.
2. Marcar la primera casilla solo después de ese paso.
3. Casos de `hecha`, estado ausente (`faltan --estado`) y estado no válido (`estado no válido`), con sus pruebas.
4. Ejecutar la suite completa y revisar el diff.
