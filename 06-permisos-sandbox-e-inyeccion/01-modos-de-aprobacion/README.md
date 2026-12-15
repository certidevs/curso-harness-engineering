# 6.1 Modos de aprobación: qué se aprueba y qué no

Lección en el campus: [6.1 Modos de aprobación: qué se aprueba y qué no](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/e52db0eb-a432-4326-bcbe-20305e82374b)

Cada acción del agente se permite, se pregunta o se bloquea. La práctica consiste en anotar qué esperas antes de pedir una acción y comparar tu expectativa con lo que decide la sesión.

## Qué hay aquí

- `decisiones-de-aprobacion.md`: la tabla de la práctica con seis acciones de `tareas`, su riesgo y lo que decide cada arnés con las reglas de la lección 6.4; los modos de Claude Code y tres comprobaciones antes de aprobar.

## Cómo usarlo

Con la configuración por defecto:

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/modos
cd ~/practicas/modos
claude
```

Rellena la columna "Lo que esperas", revisa `/permissions` y pide:

```text
Ejecuta npm test y dime si las pruebas pasan. No cambies ficheros.
```

Anota si pregunta y qué orden exacta propone. Repite con las reglas de la lección 6.4:

```bash
sh herramientas/copia-de-trabajo.sh 06-permisos-sandbox-e-inyeccion/04-endurecer-los-permisos/proyecto ~/practicas/modos-con-reglas
```

En esa copia, `/permissions` muestra las reglas del proyecto en las pestañas `Allow`, `Ask` y `Deny`, y `npm test` pasa sin preguntar.

No cambies de modo para forzar un resultado: lo que interesa es comparar lo que esperabas con lo que decide tu sesión.
