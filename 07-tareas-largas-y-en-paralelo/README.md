# 7. Tareas largas y en paralelo

Memoria entre sesiones en ficheros versionados, una copia de trabajo por tarea con git worktree, tareas en segundo plano y reparto de una funcionalidad entre varios agentes.

- [7.1 Tareas largas: memoria entre sesiones](01-tareas-largas/): plan, registro de progreso y script de arranque para que una sesión nueva retome el trabajo.
- [7.2 Git worktrees: una copia por tarea](02-git-worktrees/): scripts para crear y retirar un worktree por tarea sin perder trabajo sin guardar.
- [7.3 Tareas en segundo plano y en la nube](03-segundo-plano-y-nube/): la petición de solo lectura lista para delegar y las órdenes para lanzarla y consultarla en cada arnés.
- [7.4 Repartir una tarea entre varios agentes](04-repartir-una-tarea/): el contrato de importar y exportar, los dos módulos con sus pruebas y la integración en el CLI.
- [7.5 Dos tareas en paralelo de principio a fin](05-dos-tareas-en-paralelo/): ordenar y contar desarrollados en dos worktrees e integrados, con el script que lanza los dos agentes.

Vuelve al [índice del repositorio](../README.md).
