# 8.4 Las reglas de revisión de tu repositorio

Lección en el campus: [8.4 Las reglas de revisión de tu repositorio](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/8052dde6-9a55-4692-895b-0f34613ae873)

Las reglas de revisión viven en un fichero del repositorio, con su severidad, para que las apliquen igual una persona, el agente local y la integración continua. `proyecto/` trae la lista de `tareas` y el mapa que la cita; `cambio-de-ejemplo.diff` es el cambio de la lección para ponerla a prueba.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `proyecto/docs/revision.md` | Tres reglas bloqueantes y una sugerencia, el formato del hallazgo y cuándo se cambia la lista. |
| `proyecto/AGENTS.md` y `proyecto/CLAUDE.md` | El mapa del proyecto, que ahora indica dónde están las reglas de revisión. Así los cuatro arneses las encuentran sin que se lo digas. |
| `cambio-de-ejemplo.diff` | Un cambio que deja de aceptar el estado `hecha`. Rompe una regla bloqueante. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 08-revision-de-codigo-con-agentes/04-reglas-de-revision/proyecto ~/practicas/reglas
cd ~/practicas/reglas
git apply "$CURSO/08-revision-de-codigo-con-agentes/04-reglas-de-revision/cambio-de-ejemplo.diff"
npm test
```

`npm test` falla en `filtrar --estado hecha devuelve solo las completadas`: la señal ya detecta el cambio. Ahora pide la revisión con cualquier arnés:

```text
Revisa el cambio pendiente aplicando docs/revision.md. Para cada hallazgo indica fichero, línea, regla y severidad. No modifiques archivos.
```

En la lección, el revisor marcó como bloqueante el cambio de `src/filtrar.js` (rompe la primera regla), confirmó el fallo de la prueba y señaló como menor el código que deja de alcanzarse. Comprueba que tu informe usa las severidades de la lista y no inventa otras. Deshaz el cambio con `git checkout -- src/filtrar.js`.

## Cómo entrega cada arnés la lista al revisor

| Arnés | Cómo |
|---|---|
| Claude Code | Pide que lea `docs/revision.md` o cítalo en el mapa, como aquí. |
| Codex | `AGENTS.md` lo cita; para reglas muy breves puedes escribirlas en el propio `AGENTS.md`. |
| OpenCode | Lee `AGENTS.md`; también puedes configurar un agente revisor que lea el fichero. |
| Pi | Lee `AGENTS.md` al arrancar; indícale la ruta si lanzas una revisión sin interfaz. |
