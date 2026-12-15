# Contrato de reparto

## Importar

- Ficheros: `src/importar.js` y `test/importar.test.js`. Nada más.
- Entrada: texto JSON con un array de tareas.
- Salida: un array de objetos `{ titulo, hecha }`, con `titulo` sin espacios en los extremos.
- Errores: lanza `Error` con mensaje en español si el texto no es JSON (`el JSON no es válido`), si no es un array (`se esperaba una lista de tareas`) o si una tarea no tiene `titulo` de texto o `hecha` booleano (`la tarea 2 no tiene titulo` o `la tarea 2 no tiene hecha`; el número empieza en 1).
- Pruebas: JSON válido, JSON roto, lista con una tarea sin `titulo` y con `hecha` de otro tipo.

## Exportar

- Ficheros: `src/exportar.js` y `test/exportar.test.js`. Nada más.
- Entrada: un array de tareas con `titulo` y `hecha`.
- Salida: texto CSV con la cabecera `titulo,hecha` y una línea por tarea; `hecha` se escribe `true` o `false`. Sin salto de línea final.
- Campos especiales: un título con coma, comillas o salto de línea va entre comillas dobles, y sus comillas se duplican (`"dijo ""hola"""`).
- Pruebas: lista vacía (solo la cabecera), títulos normales y títulos con coma y con comillas.

## Integración

- Responsable único, después de las dos anteriores: `src/cli.js` y `test/cli-reparto.test.js`.
- `importar <fichero.json>` lee el fichero, añade cada tarea con `anadir` y marca con `hecho` las que vengan hechas. Imprime `N tareas importadas`.
- `exportar` imprime el CSV de todas las tareas.
- Cada parte termina con `npm test` en verde y la revisión de sus ficheros.
