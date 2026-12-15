# Harness Engineering para agentes de código

Código y configuración del curso [Harness Engineering para agentes de código](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5) de CertiDevs.

Cada lección tiene aquí una carpeta con el resultado ya montado: el proyecto de práctica tal como queda al terminar la lección, la configuración de cada arnés y los scripts que se usan. Lees la lección, abres su carpeta y tienes delante el código que explica, probado y listo para ejecutarlo con tu agente. No tienes que escribirlo a mano.

## Qué hay en el repositorio

```text
plantilla/                          el proyecto tareas sin arnés: punto de partida del curso
herramientas/copia-de-trabajo.sh    crea una copia de cualquier proyecto con Git ya inicializado
01-del-modelo-al-agente/            una carpeta por módulo y, dentro, una por lección
...
10-medir-y-mantener/
11-proyecto-final/                  enunciado y lista de comprobación del proyecto final
NOVEDADES.md                        qué ha cambiado y cuándo
```

Dentro de cada lección:

- `README.md`: qué consigues en esa lección, qué contiene la carpeta y cómo usarlo.
- `proyecto/`: el proyecto `tareas` tal como queda al terminar la lección, completo y ejecutable. Solo aparece cuando la lección cambia el proyecto.
- Scripts y hojas de trabajo cuando el resultado de la lección no es un cambio en el proyecto (medir tokens, grabar una traza, crear worktrees).

## El proyecto tareas

Todo el curso trabaja sobre el mismo repositorio pequeño: `tareas`, un CLI de lista de tareas en Node.js sin dependencias externas, que guarda los datos en `tareas.json` y se prueba con el ejecutor de pruebas que incluye Node.

```bash
cd plantilla
npm test
node src/cli.js anadir "comprar pan"
node src/cli.js listar
node src/cli.js hecho 1
```

`plantilla/` es el punto de partida: funciona, pero no tiene arnés. A lo largo del curso se le añade el mapa para agentes, la especificación y las pruebas de `filtrar`, guardarraíles, permisos, revisión e integración continua.

## Qué necesitas

- Node.js 22 o superior y Git.
- `jq` para leer las trazas JSON de los módulos 1, 9 y 10 (`brew install jq`, `sudo apt install jq` o `winget install jqlang.jq`).
- Al menos uno de los cuatro arneses. Con uno basta para seguir el curso; las carpetas traen la configuración de los cuatro cuando la lección los compara.

| Arnés | Instalación | Qué cuenta necesita |
|---|---|---|
| [Claude Code](https://code.claude.com/docs/en/setup) | `curl -fsSL https://claude.ai/install.sh \| bash` | Suscripción de Claude o clave de API de Anthropic |
| [Codex](https://developers.openai.com/codex/cli) | `npm install -g @openai/codex` | Plan de ChatGPT o clave de API de OpenAI |
| [OpenCode](https://opencode.ai/docs/) | `npm install -g @opencode/cli` | Cualquier proveedor compatible, también modelos locales |
| [Pi](https://pi.dev) | `curl -fsSL https://pi.dev/install.sh \| sh` | Cualquier proveedor compatible, también modelos locales |

En Windows, sigue las instrucciones de cada enlace: Claude Code y Pi tienen instalador de PowerShell, y los scripts `.sh` de este repositorio funcionan en Git Bash o en WSL.

## Cómo trabajar con el repositorio

1. Clona el repositorio:

   ```bash
   git clone https://github.com/certidevs/curso-harness-engineering.git
   cd curso-harness-engineering
   export CURSO="$PWD"
   ```

   Las lecciones llaman a sus scripts como `"$CURSO/<módulo>/<lección>/script.sh"`, así funcionan desde cualquier carpeta. Si abres otra terminal, vuelve a definir `CURSO` o añade esa línea, con la ruta completa del clon, a tu `~/.bashrc` o `~/.zshrc`.

2. Haz una copia de trabajo del proyecto de la lección, fuera del clon:

   ```bash
   sh herramientas/copia-de-trabajo.sh 02-contexto-e-instrucciones/02-repositorios-pensados-para-agentes/proyecto ~/practicas/mapa
   cd ~/practicas/mapa
   ```

   El script copia la carpeta, inicializa Git con un primer commit e instala las dependencias si el proyecto las tiene. Trabajar en una copia tiene tres ventajas: puedes romper y deshacer con `git diff` y `git checkout`, los hooks y los worktrees necesitan un repositorio propio, y los arneses leen la configuración de la raíz del repositorio en el que arrancan, no de una subcarpeta del clon.

3. Abre tu agente en la copia (`claude`, `codex`, `opencode` o `pi`) y sigue la lección.

Para ver exactamente qué añade una lección, compárala con la plantilla desde la raíz del clon:

```bash
git diff --no-index plantilla 02-contexto-e-instrucciones/02-repositorios-pensados-para-agentes/proyecto
```

Y para comparar tu trabajo con el resultado de la lección:

```bash
git diff --no-index 02-contexto-e-instrucciones/02-repositorios-pensados-para-agentes/proyecto ~/practicas/mapa
```

## Mantenerlo al día

El repositorio se actualiza cuando cambia una lección o una versión de los arneses. Para traer los cambios:

```bash
git pull
```

`NOVEDADES.md` resume cada cambio con su fecha y `git log --oneline -- <carpeta>` muestra el historial de una lección concreta. Como trabajas en copias fuera del clon, `git pull` nunca choca con tus prácticas.

## Lecciones

**[1. Del modelo al agente](01-del-modelo-al-agente/)**

- [1.1 Una tarea de principio a fin con su arnés](01-del-modelo-al-agente/01-una-tarea-de-principio-a-fin/): tareas con el comando buscar que un agente añadió con sus pruebas, como en la sesión de la lección.
- [1.2 Modelos de lenguaje para programar](01-del-modelo-al-agente/02-modelos-de-lenguaje/): contador de tokens de AGENTS.md y script que guarda una traza de Pi con el uso de cada turno.
- [1.3 El bucle del agente y sus herramientas](01-del-modelo-al-agente/03-el-bucle-del-agente/): script que graba una vuelta del bucle con Pi y extrae petición, herramienta, resultado y respuesta.
- [1.4 Entorno, herramientas, señales y límites](01-del-modelo-al-agente/04-entorno-herramientas-senales-y-limites/): las cuatro piezas del arnés de tareas clasificadas, con el límite que falta y cómo configurarlo.
- [1.5 Claude Code, Codex, OpenCode y Pi](01-del-modelo-al-agente/05-claude-code-codex-opencode-y-pi/): tabla de equivalencias entre los cuatro arneses y script que hace la misma pregunta a los que tengas instalados.

**[2. Contexto e instrucciones](02-contexto-e-instrucciones/)**

- [2.1 La ventana de contexto como presupuesto](02-contexto-e-instrucciones/01-la-ventana-de-contexto/): tareas con el servidor MCP de Context7 configurado para Claude Code, listo para medir con /context.
- [2.2 Repositorios pensados para agentes](02-contexto-e-instrucciones/02-repositorios-pensados-para-agentes/): tareas con AGENTS.md en la raíz, CLAUDE.md que lo importa y una regla local para las pruebas.
- [2.3 La documentación como registro del sistema](02-contexto-e-instrucciones/03-la-documentacion-como-registro/): el mapa con enlaces a la especificación y a la documentación oficial, y un registro de decisión.
- [2.4 Tu primer arnés mínimo en un repositorio](02-contexto-e-instrucciones/04-tu-primer-arnes-minimo/): mapa, señal y un límite real (git push bloqueado), con la prueba que pidió la tarea delegada.

**[3. Skills, comandos y herramientas](03-skills-comandos-y-herramientas/)**

- [3.1 Skills: conocimiento que se carga cuando hace falta](03-skills-comandos-y-herramientas/01-skills/): la skill nueva-funcionalidad en las rutas que descubren los cuatro arneses.
- [3.2 Comandos y prompts reutilizables](03-skills-comandos-y-herramientas/02-comandos-reutilizables/): el comando /revisa-diff para OpenCode, Claude Code y Pi, y su equivalente como skill en Codex.
- [3.3 MCP y herramientas externas](03-skills-comandos-y-herramientas/03-mcp/): el servidor de documentación Context7 configurado en el proyecto para los cuatro arneses.
- [3.4 Subagentes: contexto aislado para subtareas](03-skills-comandos-y-herramientas/04-subagentes/): un revisor de solo lectura para Claude Code y OpenCode y un script que prepara el diff que revisa.

**[4. Especificaciones y pruebas como señal](04-especificaciones-y-pruebas/)**

- [4.1 Cómo sabe un agente si ha acertado](04-especificaciones-y-pruebas/01-como-sabe-un-agente-si-ha-acertado/): la salida real de npm test explicada línea a línea y un fallo provocado para comparar.
- [4.2 Especificaciones que se pueden comprobar](04-especificaciones-y-pruebas/02-especificaciones-comprobables/): la especificación de filtrar convertida en criterios observables, cada uno con su prueba.
- [4.3 Desarrollo guiado por pruebas con agentes](04-especificaciones-y-pruebas/03-tdd-con-agentes/): tareas con la prueba de aceptación de filtrar en rojo, el punto de partida para delegar el verde.
- [4.4 Un ciclo rojo-verde dirigido por el agente](04-especificaciones-y-pruebas/04-ciclo-rojo-verde/): filtrar implementado con cinco pruebas en verde, y la rotura que la suite debe detectar.

**[5. Guardarraíles automáticos](05-guardarrailes-automaticos/)**

- [5.1 Guardarraíles: reglas que se comprueban solas](05-guardarrailes-automaticos/01-guardarrailes/): dónde va cada comprobación de tareas y cómo ver fallar la suite antes de confiar en ella.
- [5.2 Linters, tipos y formateadores](05-guardarrailes-automaticos/02-linters-tipos-y-formateadores/): tareas con ESLint, Prettier y npm run check, con una regla que explica cómo corregirse.
- [5.3 Hooks: comprobar antes de cada commit](05-guardarrailes-automaticos/03-hooks-de-git/): el hook pre-commit versionado en .githooks que bloquea commits con npm run check en rojo.
- [5.4 Hooks del agente: comprobar en cada acción](05-guardarrailes-automaticos/04-hooks-del-agente/): hooks de Claude Code que protegen scripts/verify.sh y formatean cada fichero que edita el agente.
- [5.5 Conecta los guardarraíles de un repositorio](05-guardarrailes-automaticos/05-cadena-de-guardarrailes/): la cadena completa (hooks del agente, pre-commit y npm run check) y los tres fallos para probarla.

**[6. Permisos, sandbox e inyección de instrucciones](06-permisos-sandbox-e-inyeccion/)**

- [6.1 Modos de aprobación: qué se aprueba y qué no](06-permisos-sandbox-e-inyeccion/01-modos-de-aprobacion/): hoja de decisiones de aprobación para tareas y cómo leer la configuración efectiva.
- [6.2 Sandbox: aislar al agente de tu máquina](06-permisos-sandbox-e-inyeccion/02-sandbox/): el alcance que necesita tareas (procesos, ficheros, red) y el sandbox de Codex configurado.
- [6.3 Inyección de instrucciones vía contenido](06-permisos-sandbox-e-inyeccion/03-inyeccion-de-instrucciones/): la práctica de la nota inocua y un script que comprueba si la sesión hizo algo más que leer.
- [6.4 Endurece los permisos de un repositorio](06-permisos-sandbox-e-inyeccion/04-endurecer-los-permisos/): permitir, preguntar y bloquear las mismas órdenes en Claude Code, OpenCode y Codex.

**[7. Tareas largas y en paralelo](07-tareas-largas-y-en-paralelo/)**

- [7.1 Tareas largas: memoria entre sesiones](07-tareas-largas-y-en-paralelo/01-tareas-largas/): plan, registro de progreso y script de arranque para que una sesión nueva retome el trabajo.
- [7.2 Git worktrees: una copia por tarea](07-tareas-largas-y-en-paralelo/02-git-worktrees/): scripts para crear y retirar un worktree por tarea sin perder trabajo sin guardar.
- [7.3 Tareas en segundo plano y en la nube](07-tareas-largas-y-en-paralelo/03-segundo-plano-y-nube/): la petición de solo lectura lista para delegar y las órdenes para lanzarla y consultarla en cada arnés.
- [7.4 Repartir una tarea entre varios agentes](07-tareas-largas-y-en-paralelo/04-repartir-una-tarea/): el contrato de importar y exportar, los dos módulos con sus pruebas y la integración en el CLI.
- [7.5 Dos tareas en paralelo de principio a fin](07-tareas-largas-y-en-paralelo/05-dos-tareas-en-paralelo/): ordenar y contar desarrollados en dos worktrees e integrados, con el script que lanza los dos agentes.

**[8. Revisión de código con agentes](08-revision-de-codigo-con-agentes/)**

- [8.1 Qué revisa el agente y qué revisa una persona](08-revision-de-codigo-con-agentes/01-que-revisa-el-agente-y-que-una-persona/): el reparto de la revisión en una hoja y un script de primer pase en solo lectura.
- [8.2 Revisión automática en cada pull request](08-revision-de-codigo-con-agentes/02-revision-automatica-en-pull-requests/): workflow que revisa cada pull request con Codex en solo lectura y publica el informe en otro paso.
- [8.3 Un ciclo de revisión entre agentes](08-revision-de-codigo-con-agentes/03-un-ciclo-de-revision-entre-agentes/): subagente revisor con su lista, un script que revisa la rama contra main y la corrección que pidió la revisión, con sus pruebas.
- [8.4 Las reglas de revisión de tu repositorio](08-revision-de-codigo-con-agentes/04-reglas-de-revision/): la lista de revisión de tareas con severidades, el mapa que la cita y un cambio de ejemplo para ponerla a prueba.

**[9. Integración continua y automatizaciones](09-integracion-continua/)**

- [9.1 Modo sin interfaz: el agente en un script](09-integracion-continua/01-modo-sin-interfaz/): un script que lanza cualquiera de los cuatro arneses sin interfaz y extrae respuesta y uso.
- [9.2 Agentes en GitHub Actions y GitLab CI](09-integracion-continua/02-agentes-en-github-actions-y-gitlab-ci/): los workflows de revisión de solo lectura para GitHub Actions y GitLab CI.
- [9.3 Tareas programadas de mantenimiento](09-integracion-continua/03-tareas-programadas/): workflow semanal que compara el mapa con el repositorio y deja el informe como artefacto.
- [9.4 Un agente en la integración continua](09-integracion-continua/04-un-agente-en-la-integracion-continua/): integración continua completa con lint, pruebas y revisión del agente sobre el diff.

**[10. Medir y mantener](10-medir-y-mantener/)**

- [10.1 Medir el arnés: coste, tiempos y aciertos](10-medir-y-mantener/01-medir-el-arnes/): script que mide una petición y añade una fila a la hoja de medidas.
- [10.2 Limpieza continua: lo que se degrada](10-medir-y-mantener/02-limpieza-continua/): comprobador del mapa que detecta rutas y scripts que ya no existen, sin necesidad de agente.
- [10.3 Una rutina de mantenimiento del arnés](10-medir-y-mantener/03-rutina-de-mantenimiento/): la rutina semanal montada (comprobador, revisión del agente y registro) y su workflow.

**[Proyecto final: monta el arnés de un repositorio y entrégale una funcionalidad](11-proyecto-final/)**

## Comprobado antes de publicar

Cada `proyecto/` pasa `npm test` (y `npm run check` cuando tiene guardarraíles), salvo el de la lección 4.3, que está en rojo a propósito porque es el punto de partida de un ciclo rojo-verde. Las configuraciones de los arneses siguen el formato de sus versiones actuales y se han validado con sus propias herramientas cuando lo permiten (por ejemplo, `codex execpolicy check` para las reglas de Codex y `opencode debug config` para OpenCode), y los workflows de GitHub Actions pasan `actionlint`. Los scripts no guardan credenciales: cada arnés usa la sesión o la clave que tengas configurada.

## Dudas

Pregunta en el foro del curso, dentro de la plataforma. Si encuentras un error en el repositorio, indica la carpeta y la orden que has ejecutado.
