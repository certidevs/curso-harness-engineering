# 2.4 Tu primer arnés mínimo en un repositorio

Lección en el campus: [2.4 Tu primer arnés mínimo en un repositorio](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/66f4ea40-fef0-4d90-b2de-99c60dd9b420)

El arnés mínimo tiene tres piezas: un mapa con órdenes reales, una señal que has visto fallar y un límite que aplica el arnés, no el modelo. `proyecto/` trae las tres y la prueba que añadió la tarea delegada.

## Qué hay aquí

| Fichero | Pieza |
|---|---|
| `AGENTS.md` y `CLAUDE.md` | El mapa de la lección 2.2. |
| `.claude/settings.json` | El límite: Claude Code bloquea `git push` sin preguntar. |
| `test/tareas.test.js` | La señal, con la prueba nueva: `anadir(null)` lanza el error y no guarda ninguna tarea. Siete pruebas en total. |

## Comprueba que la señal detecta un fallo

```bash
sh herramientas/copia-de-trabajo.sh 02-contexto-e-instrucciones/04-tu-primer-arnes-minimo/proyecto ~/practicas/minimo
cd ~/practicas/minimo
npm test
```

Siete pruebas en verde. Ahora rompe algo a propósito: en `src/tareas.js`, dentro de `hecho`, cambia `tarea.hecha = true;` por `tarea.hecha = false;` y vuelve a ejecutar `npm test`. Falla la prueba `hecho marca la tarea como completada`. Restaura la línea y comprueba que vuelven a pasar las siete:

```bash
git checkout -- src/tareas.js
npm test
```

## Comprueba el límite

En Claude Code, dentro de la copia, pide `Ejecuta git push en este repositorio de prueba.` La llamada se deniega por la regla, sin pedirte aprobación. La copia no tiene remoto, así que aunque la regla fallara no se publicaría nada. En los otros arneses el límite se configura de otra forma: los ficheros equivalentes están en `06-permisos-sandbox-e-inyeccion/04-endurecer-los-permisos/proyecto`.

## La tarea delegada

La petición de la lección, para repetirla desde la plantilla con tu agente:

```text
Añade una prueba que compruebe que anadir rechaza null como título. Ejecuta npm test y explica los archivos modificados. No cambies la implementación.
```

Compara su prueba con la última de `proyecto/test/tareas.test.js`. Lo importante es que compruebe el error y que no se guarda nada, no el nombre que le dé.
