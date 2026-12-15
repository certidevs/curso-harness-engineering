# 8.3 Un ciclo de revisión entre agentes

Lección en el campus: [8.3 Un ciclo de revisión entre agentes](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/3bb64fcb-8111-4d7d-bd28-742e9a496f9d)

En el ciclo entre agentes, uno escribe, otro revisa con contexto limpio y solo lectura, y el primero corrige con los hallazgos. `proyecto/` trae el revisor, la lista que aplica, un script para revisar la rama y el resultado de la corrección de la lección: el CLI vuelve a decir qué comando rechaza, con tres pruebas nuevas.

## Qué hay aquí

`proyecto/` parte de `tareas` con `filtrar` y `npm run check`, y añade:

| Fichero | Papel en el ciclo |
|---|---|
| `docs/revision.md` | La lista que aplica el revisor: estados y errores de `filtrar`, pruebas de lo modificado y errores del CLI que conservan la información. |
| `.claude/agents/revisor.md` | El subagente revisor: solo `Read`, `Grep` y `Glob`, y un formato de hallazgo con fichero, línea, regla, efecto y reproducción. |
| `scripts/revisar-rama.sh` | Revisión de la rama contra `main` sin interfaz. Deja el diff y el informe en `.revision/`. |
| `src/cli.js` | La corrección: un comando desconocido se nombra en el error y la falta de comando tiene su propio mensaje. |
| `test/cli.test.js` | Las tres pruebas que pidió el revisor: comando desconocido, falta de comando y que los dos mensajes se distingan. |

## Repite el ciclo

Parte del proyecto e introduce el fallo de la lección en una rama:

```bash
sh herramientas/copia-de-trabajo.sh 08-revision-de-codigo-con-agentes/03-un-ciclo-de-revision-entre-agentes/proyecto ~/practicas/ciclo
cd ~/practicas/ciclo
git checkout -b mensaje
```

En `src/cli.js`, cambia `` `comando desconocido: ${comando}` `` por `"comando desconocido"`. `npm run check` falla: las pruebas de `test/cli.test.js` lo detectan. Bórralas para ver lo que vio el revisor de la lección, que no las tenía:

```bash
rm test/cli.test.js
npm run check
```

Ahora pasa. Revisa:

```bash
sh scripts/revisar-rama.sh
```

O en una sesión de Claude Code:

```text
Pide al subagente revisor que revise el diff y docs/revision.md. Para cada hallazgo pide archivo, línea, efecto y cómo reproducirlo. No modifiques archivos.
```

El informe debe señalar que el error ya no nombra el comando (regla 3) y que no hay prueba del cambio (regla 2). Después, como autor, pide la corrección con el informe delante y compara con `proyecto/src/cli.js` y `proyecto/test/cli.test.js`. Termina con `npm run check` ejecutado por ti.

## Los límites del ciclo

- El revisor no ejecuta pruebas: lo dirá en su informe. Las ejecutas tú o la integración continua.
- Que el prompt diga "solo lectura" no limita nada; lo limitan las herramientas del subagente. Compruébalo en `/agents`.
- Si autor y revisor comparten sesión, el revisor hereda el contexto del autor. Usa el subagente o una sesión nueva.
