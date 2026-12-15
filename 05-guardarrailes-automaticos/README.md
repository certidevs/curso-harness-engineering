# 5. Guardarraíles automáticos

Reglas que se comprueban solas: linter con mensaje de remedio, formateador, hook de Git antes de cada commit y hooks del agente en cada edición.

- [5.1 Guardarraíles: reglas que se comprueban solas](01-guardarrailes/): dónde va cada comprobación de tareas y cómo ver fallar la suite antes de confiar en ella.
- [5.2 Linters, tipos y formateadores](02-linters-tipos-y-formateadores/): tareas con ESLint, Prettier y npm run check, con una regla que explica cómo corregirse.
- [5.3 Hooks: comprobar antes de cada commit](03-hooks-de-git/): el hook pre-commit versionado en .githooks que bloquea commits con npm run check en rojo.
- [5.4 Hooks del agente: comprobar en cada acción](04-hooks-del-agente/): hooks de Claude Code que protegen scripts/verify.sh y formatean cada fichero que edita el agente.
- [5.5 Conecta los guardarraíles de un repositorio](05-cadena-de-guardarrailes/): la cadena completa (hooks del agente, pre-commit y npm run check) y los tres fallos para probarla.

Vuelve al [índice del repositorio](../README.md).
