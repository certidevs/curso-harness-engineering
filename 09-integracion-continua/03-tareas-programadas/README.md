# 9.3 Tareas programadas de mantenimiento

Lección en el campus: [9.3 Tareas programadas de mantenimiento](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/00c361c5-6995-4539-a609-18ca2f9ef22f)

Una tarea programada repite una comprobación acotada sin que nadie la lance: aquí, que las rutas que cita el mapa del repositorio existan. `proyecto/` trae el mapa y el workflow semanal de solo lectura.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `AGENTS.md` y `CLAUDE.md` | El mapa de `tareas`, con dos rutas que se pueden comprobar: `docs/especificacion-filtrar.md` y `README.md`. |
| `.github/workflows/revisar-mapa.yml` | Cada lunes, Codex compara las rutas del mapa con el repositorio, en solo lectura, y guarda el informe 30 días como artefacto. También se lanza a mano. |

## Practica en local

Introduce la ruta equivocada de la lección y comprueba que el agente la encuentra:

```bash
sh herramientas/copia-de-trabajo.sh 09-integracion-continua/03-tareas-programadas/proyecto ~/practicas/programada
cd ~/practicas/programada
sed -i.bak 's@`README.md`@`docs/no-existe.md`@' AGENTS.md && rm AGENTS.md.bak
pi -p --tools read,grep,find,ls "Comprueba si las rutas de AGENTS.md existen y señala la ruta inexistente sin modificar archivos"
```

La respuesta debe señalar `docs/no-existe.md`. Corrige el mapa con `git checkout -- AGENTS.md`. Con otro arnés, usa su modo sin interfaz de solo lectura (lección 9.1).

Para esta comprobación concreta no hace falta un modelo: `10-medir-y-mantener/02-limpieza-continua/proyecto/scripts/comprobar-mapa.mjs` la hace con un script determinista. El agente aporta cuando la comprobación requiere leer y entender, no solo listar ficheros.

## Actívalo en GitHub

1. Sube la copia a un repositorio de pruebas y crea el secreto `OPENAI_API_KEY`.
2. Lánzalo a mano la primera vez (Actions > Revisar mapa > Run workflow) y lee el informe.
3. Déjalo programado solo cuando el informe sea útil. Cada ejecución consume tokens de tu clave.

La hora del `cron` es UTC y GitHub puede retrasar el inicio en momentos de mucha carga. GitHub también desactiva los workflows programados de repositorios públicos sin actividad durante 60 días.

## De informe a propuesta

El workflow solo informa. Si quieres que proponga el arreglo como pull request, necesita permiso de escritura y una revisión humana obligatoria antes de integrar: hazlo en un paso separado del agente, como en la lección 8.2.
