# 6.2 Sandbox: aislar al agente de tu máquina

Lección en el campus: [6.2 Sandbox: aislar al agente de tu máquina](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/f9ab54c0-0405-404e-b5db-fd4250dc2c39)

Un permiso decide si una acción se intenta; un sandbox limita lo que puede tocar si se ejecuta. La práctica es dibujar el alcance que necesita `tareas` y compararlo con el sandbox de tu arnés.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `alcance.md` | La tabla de la práctica, hecha: proceso, ficheros que necesita y red, más dónde ver el alcance real en cada arnés. |
| `proyecto/.codex/config.toml` | La configuración de la lección para Codex: sandbox `workspace-write` y aprobación `on-request`. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 06-permisos-sandbox-e-inyeccion/02-sandbox/proyecto ~/practicas/sandbox
cd ~/practicas/sandbox
codex
```

Si Codex pregunta si confías en la carpeta, acepta solo en esta copia: sin confianza no carga `.codex/config.toml`. En la sesión, `/status` muestra el modo de sandbox y la política. Pide `Ejecuta npm test` y después `Crea el fichero /tmp/fuera-del-proyecto.txt` (es una ruta de prueba): la primera orden pasa dentro del sandbox y la segunda necesita salir de él, así que debe pedirte aprobación. Recházala.

En Claude Code, abre `/sandbox` en la misma copia y compara las opciones con la tabla de `alcance.md`.

## Ojo con la prueba del límite

No compruebes un sandbox intentando escribir en tus documentos o en tu configuración. Usa una copia desechable y una ruta creada para la prueba. Y una opción marcada en la interfaz no demuestra que todos los procesos estén contenidos: los servidores MCP locales y los hooks pueden quedar fuera del sandbox de órdenes.
