# 4.3 Desarrollo guiado por pruebas con agentes

Lección en el campus: [4.3 Desarrollo guiado por pruebas con agentes](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/31f7f208-7347-4dbc-bde6-1dd4ec573079)

En TDD con agentes, la prueba la fija una persona antes de que el agente escriba código. Esta carpeta trae ese punto de partida: la plantilla con la prueba de aceptación de `filtrar` ya escrita y en rojo.

## Qué hay aquí

`proyecto/` es la plantilla con un fichero más:

- `test/filtrar.test.js`: la prueba de la lección. Ejecuta `node src/cli.js filtrar` sin `--estado` en un directorio temporal y exige que termine con error y escriba `faltan --estado`.

`proyecto/` está en rojo a propósito: `npm test` falla.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 04-especificaciones-y-pruebas/03-tdd-con-agentes/proyecto ~/practicas/tdd
cd ~/practicas/tdd
npm test
```

Resultado: seis pruebas `ok` y una `not ok`, la nueva. Comprueba la causa en la salida: la salida de error dice `comando desconocido: filtrar` y no contiene `faltan --estado`. Ese es el rojo que quieres, porque falla por el comportamiento que falta. Si fallara por un error de importación o de sintaxis, la prueba no estaría midiendo nada todavía.

Ahora delega el verde:

```text
Implementa los casos descritos en docs/especificacion-filtrar.md y añade las pruebas de los demás criterios. No debilites la prueba de test/filtrar.test.js. Termina solo cuando npm test pase.
```

## Qué revisar en el resultado

- `git diff test/filtrar.test.js`: la prueba original sigue igual. Si el agente cambió el mensaje esperado o quitó la comprobación del código de salida, ha debilitado la señal.
- Hay una prueba por cada criterio de la especificación.
- `npm test` en verde ejecutado por ti.

La implementación de referencia, con cinco pruebas de `filtrar`, está en la lección siguiente: `04-especificaciones-y-pruebas/04-ciclo-rojo-verde/proyecto`.
