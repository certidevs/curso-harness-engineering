# 5.1 Guardarraíles: reglas que se comprueban solas

Lección en el campus: [5.1 Guardarraíles: reglas que se comprueban solas](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/0a57f2b2-6028-4f00-87bb-b97ac9e6f327)

Un guardarraíl detecta un error sin que nadie se acuerde de buscarlo. La lección lo demuestra rompiendo una prueba a propósito; aquí tienes la demostración y el mapa de los guardarraíles que montan las lecciones siguientes.

## Qué hay aquí

- `donde-va-cada-comprobacion.md`: los cinco puntos de la cadena (hook del agente, formato tras editar, `npm run check`, `pre-commit` e integración continua), qué detecta cada uno y en qué lección se monta.

## La rotura de la lección

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/guardarrail
cd ~/practicas/guardarrail
```

En `test/tareas.test.js`, dentro de la prueba `listar muestra todas las tareas`, cambia `assert.equal(listar().length, 2)` por `assert.equal(listar().length, 3)` y ejecuta `npm test`. La suite falla con `2 !== 3` y termina con código 1: es la señal que un guardarraíl convierte en un freno. Puedes comparar tu salida con `04-especificaciones-y-pruebas/01-como-sabe-un-agente-si-ha-acertado/salida-con-un-fallo.txt`.

Deshaz el cambio con `git checkout -- test/tareas.test.js`.

Ahora la pregunta de la lección: ¿quién habría ejecutado `npm test` si no lo hubieras hecho tú? En la plantilla, nadie. Las lecciones 5.2 a 5.5 responden con lint, hooks de Git y hooks del agente.
