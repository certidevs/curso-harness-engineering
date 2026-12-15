# Especificación: comando filtrar

El repositorio debe ofrecer un comando `filtrar` que muestre las tareas según su estado.

## Comportamiento

- `filtrar --estado pendiente` muestra solo las tareas pendientes.
- `filtrar --estado hecha` muestra solo las tareas completadas.
- `filtrar` sin `--estado` falla con el mensaje `faltan --estado`.
- `filtrar --estado otra-cosa` falla con el mensaje `estado no válido`.
- El formato de cada línea de salida es el mismo que el de `listar`.

## Verificación

El comando se prueba en `test/filtrar.test.js` con al menos cuatro casos: filtro de pendientes, filtro de completadas, falta de `--estado` y estado no válido.
