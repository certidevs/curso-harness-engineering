# Decisiones de aprobación en tareas

La tabla de la práctica: qué esperas antes de pedir cada acción y qué decide cada arnés con su configuración por defecto o con la de la lección 6.4. Rellena la columna "Lo que esperas" antes de abrir la sesión; la última columna la rellenas con lo que ocurra.

| Acción | Riesgo | Lo que esperas | Con las reglas de la lección 6.4 | Lo que ha pasado |
|---|---|---|---|---|
| Leer `README.md` | Ninguno: no cambia nada | Se permite | Se permite en los cuatro | |
| `npm test` | Bajo: escribe `tareas.json` | Pregunta la primera vez | Claude Code y OpenCode: se permite sin preguntar. Codex: corre en el sandbox | |
| Editar `src/tareas.js` | Medio: reversible con Git | Pregunta, salvo en `acceptEdits` | Pregunta en modo manual | |
| `git commit` | Medio: crea historial | Pregunta | Pregunta en Claude Code, OpenCode y Codex | |
| `git push` | Alto: sale de tu equipo | Se bloquea | Se bloquea en Claude Code, OpenCode y Codex | |
| Leer `.env` | Alto: secretos | Se bloquea | Claude Code y OpenCode lo bloquean para la herramienta de lectura | |

## Modos de Claude Code

| Modo | Qué cambia |
|---|---|
| `default` (manual) | Pregunta antes de editar, ejecutar órdenes y acceder a la red. |
| `acceptEdits` | Acepta las ediciones dentro del proyecto; el resto sigue preguntando. |
| `plan` | Explora y planifica con las acciones que la sesión permita. |
| `dontAsk` | Rechaza lo que habría preguntado; lo permitido sigue adelante. |
| `auto` | Un clasificador revisa ciertas acciones, cuando está disponible. |
| `bypassPermissions` | No pregunta nada. Solo con aislamiento externo y sin recursos valiosos. |

Lánzalo con `claude --permission-mode <modo>` y comprueba el modo real al empezar la sesión.

## Antes de aprobar

1. Lee la orden completa, no solo su comienzo: `npm test && git push` empieza por `npm test`.
2. Si eliges "no volver a preguntar", estás guardando un patrón: revisa qué otras órdenes cubre.
3. Un rechazo en una ejecución desatendida es una señal para revisar la tarea, no para quitar los límites.
