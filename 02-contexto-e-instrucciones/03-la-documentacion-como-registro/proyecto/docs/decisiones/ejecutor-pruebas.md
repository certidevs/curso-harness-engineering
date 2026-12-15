# Decisión: ejecutor de pruebas de Node

## Contexto

El proyecto necesita pruebas automáticas que cualquier persona o agente pueda ejecutar con una sola orden y sin instalar nada aparte de Node.js. Este documento registra la elección que se observa en la plantilla; no recoge un debate previo.

## Decisión

Las pruebas usan el ejecutor incluido en Node (`node:test` y `node:assert/strict`). El script `test` de `package.json` lo lanza sobre `test/*.test.js` con `--test-concurrency=1`, porque todas las pruebas comparten el fichero `tareas.json` de la carpeta de trabajo, y con el informe TAP, que un agente puede leer línea a línea.

## Consecuencias

- `npm test` funciona en una copia recién clonada, sin `npm install`.
- Quien escriba una prueba consulta la documentación oficial de `node:test` (https://nodejs.org/docs/latest/api/test.html), no la de Jest, Vitest u otro ejecutor: las funciones y las opciones no coinciden.
- Las pruebas no se pueden paralelizar mientras compartan `tareas.json`. Si el proyecto lo necesita, cada prueba debe usar su propio directorio temporal, como hacen las pruebas del CLI.
