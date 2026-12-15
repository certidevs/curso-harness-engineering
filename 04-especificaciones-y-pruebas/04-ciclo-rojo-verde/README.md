# 4.4 Un ciclo rojo-verde dirigido por el agente

Lección en el campus: [4.4 Un ciclo rojo-verde dirigido por el agente](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/9bb8cc89-6a19-4d1e-a1b9-b4e8769ce28e)

El ciclo completo: rojo por el comportamiento que falta, verde delegado, una rotura que la señal detecta y verde otra vez. `proyecto/` es el estado verde: `filtrar` implementado según la especificación, con cinco pruebas.

## Qué hay aquí

`proyecto/` es la plantilla con:

| Fichero | Qué aporta |
|---|---|
| `src/filtrar.js` | `filtrar(estado)`: valida el estado con los mensajes de la especificación y devuelve las tareas que coinciden. |
| `src/cli.js` | El comando `filtrar --estado <estado>`, que imprime con el mismo formato que `listar` gracias a una función `imprimir` compartida. |
| `test/filtrar.test.js` | La prueba de aceptación de la lección 4.3 y una prueba por cada criterio: pendientes, hechas, estado no válido y formato de salida. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 04-especificaciones-y-pruebas/04-ciclo-rojo-verde/proyecto ~/practicas/rojo-verde
cd ~/practicas/rojo-verde
npm test
node src/cli.js anadir "comprar pan"
node src/cli.js anadir "pagar la luz"
node src/cli.js hecho 1
node src/cli.js filtrar --estado pendiente
node src/cli.js filtrar
```

`npm test` termina con `# pass 11` y `# fail 0`. El penúltimo comando imprime `2. pagar la luz [pendiente]` y el último escribe `faltan --estado` y termina con código 1 (compruébalo con `echo $?`).

## Comprueba que la señal detecta una rotura

En `src/filtrar.js`, cambia el mensaje `faltan --estado` por `debes indicar estado` y ejecuta `npm test`. Falla la prueba `filtrar sin estado explica qué falta` y el diagnóstico muestra el texto que llegó a la salida de error. Restaura el mensaje y confirma el verde:

```bash
git checkout -- src/filtrar.js
npm test
```

Prueba también a romper el filtro: en `src/filtrar.js`, cambia `!t.hecha` por `t.hecha`. Fallan las pruebas de pendientes y de formato. Si alguna rotura no hace fallar ninguna prueba, has encontrado un criterio sin proteger.

## Compara con tu versión

Si has hecho el ciclo de la lección 4.3 con tu agente, compara las dos carpetas `src`:

```bash
diff -r <ruta-del-clon>/04-especificaciones-y-pruebas/04-ciclo-rojo-verde/proyecto/src ~/practicas/tdd/src
```

Las implementaciones pueden ser distintas. Lo que importa es que las dos cumplan los cinco criterios.
