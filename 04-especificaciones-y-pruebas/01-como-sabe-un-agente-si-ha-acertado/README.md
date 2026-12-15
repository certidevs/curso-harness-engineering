# 4.1 Cómo sabe un agente si ha acertado

Lección en el campus: [4.1 Cómo sabe un agente si ha acertado](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/97d8a24b-0f20-488e-82d1-1a12d3460346)

Una señal sirve si el agente puede leerla y actuar con ella. Aquí tienes la salida real de `npm test` en la plantilla, en verde y con un fallo provocado, para aprender a leer lo que el agente lee.

## Qué hay aquí

| Fichero | Qué contiene |
|---|---|
| `salida-en-verde.txt` | `npm test` en la plantilla: seis pruebas, todas `ok`. |
| `salida-con-un-fallo.txt` | La misma suite tras cambiar a propósito un valor esperado: una prueba `not ok` con su diagnóstico. |

## Cómo leer la salida

La suite usa el formato TAP, pensado para que lo lea un programa:

| Línea | Qué dice |
|---|---|
| `ok 2 - listar muestra todas las tareas` | La prueba 2 pasa. El nombre describe el comportamiento, no la función. |
| `not ok 2 - listar muestra todas las tareas` | La prueba 2 falla. |
| `location: '.../test/tareas.test.js:12:1'` | Dónde está la prueba que falla. |
| `2 !== 3`, `expected: 3`, `actual: 2` | Qué se esperaba y qué se obtuvo: con esto el agente sabe qué corregir. |
| `# pass 5` y `# fail 1` | El resumen. Junto con el código de salida (0 en verde, 1 con fallos), es lo que decide si la tarea ha terminado. |

En este fallo el error está en la prueba, no en el código: se cambió el valor esperado de 2 a 3. La señal no distingue esos dos casos. Por eso el agente debe leer la prueba antes de cambiar la implementación para que pase.

## Reprodúcelo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/senal
cd ~/practicas/senal
npm test
```

Después, en `test/tareas.test.js`, cambia en la prueba de `listar` `assert.equal(listar().length, 2)` por `assert.equal(listar().length, 3)`, ejecuta `npm test` y compara con `salida-con-un-fallo.txt`. Deshazlo con `git checkout -- test/tareas.test.js`.

Para ver solo lo esencial:

```bash
npm test | grep -E '^(not ok|ok |# (tests|pass|fail))'
```

Lo que esta suite no observa: `filtrar`, que todavía no existe, y la salida por pantalla del CLI. Un verde aquí solo dice algo de lo que se prueba.
