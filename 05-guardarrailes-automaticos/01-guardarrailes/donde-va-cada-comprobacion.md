# Dónde va cada comprobación

Un guardarraíl es una comprobación que se ejecuta sola en un punto fijo del trabajo. Cuanto antes salta, más barato es corregir. Esta es la cadena que montan las lecciones 5.2 a 5.5 en `tareas`:

| Momento | Guardarraíl | Qué detecta | Coste de un falso positivo | Lección |
|---|---|---|---|---|
| Mientras el agente edita | Hook `PreToolUse` | Edición de `scripts/verify.sh` | Bajo: el agente recibe el motivo y sigue | 5.4 |
| Justo después de editar | Hook `PostToolUse` con Prettier | Formato | Muy bajo: lo corrige solo | 5.4 |
| Al pedirlo | `npm run check` | Lint, formato y pruebas | Bajo | 5.2 |
| Antes de cada commit | Hook `pre-commit` de Git | Lo mismo que `npm run check` | Medio: bloquea el commit hasta corregir | 5.3 |
| En cada pull request | Integración continua | Lo mismo, en una máquina limpia | Alto: llega tarde y lo ve el equipo | 9.4 |

## Qué no es un guardarraíl

- Una línea de `AGENTS.md` que diga "no edites `scripts/verify.sh`": es una guía, el agente puede incumplirla.
- Una prueba que nadie ejecuta: solo protege si algo la lanza en un momento fijo.
- Un guardarraíl que se salta sin dejar rastro (`git commit --no-verify`): por eso la integración continua repite la comprobación.

## Cómo elegir

1. Si un error es mecánico (formato, `==` en vez de `===`), automatízalo lo más pronto posible: lint y hook.
2. Si depende del comportamiento, necesita una prueba, y la prueba necesita un momento fijo en el que se ejecute.
3. Si saltarse la comprobación es fácil, repítela en un punto que el agente no controle: la integración continua.
