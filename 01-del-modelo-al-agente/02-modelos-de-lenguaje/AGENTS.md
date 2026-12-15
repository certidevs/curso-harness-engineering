# AGENTS.md: mapa del repositorio tareas

CLI de tareas de práctica. Comandos: `anadir`, `listar`, `hecho`, `filtrar`.

## Piezas del arnés

- Pruebas: `npm test` (suite en `test/`, ejecutor `node --test`).
- Comprobaciones: `npm run check` (lint y suite completa).
- Guardarraíl local: `.githooks/pre-commit`, se activa con `git config core.hooksPath .githooks`.
- Permisos del agente: `.claude/settings.json` (permitir pruebas y CLI, preguntar commits, bloquear push y lectura de `.env`).
- Integración continua: `.github/workflows/ci.yml` (lint, pruebas y revisión del agente sin interfaz).

## Reglas del repositorio

- Toda funcionalidad nueva lleva sus pruebas en el mismo commit.
- `filtrar` sigue la especificación de `docs/especificacion-filtrar.md`; si cambia la especificación, cambian primero sus pruebas.
- No modificar `scripts/verify.sh` ni `scripts/check.sh`: los usa la verificación del proyecto.
