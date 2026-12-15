# 8.2 Revisión automática en cada pull request

Lección en el campus: [8.2 Revisión automática en cada pull request](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/40807995-64cf-452d-a28a-b6cdfec93546)

Una revisión automática corre en cada pull request en tres pasos: primero las señales del repositorio, después el agente revisor y por último la publicación del informe. `proyecto/` trae ese flujo para GitHub Actions con Codex, listo para copiar a tu repositorio, y la lista de revisión que usa.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `docs/revision.md` | Los criterios de revisión y qué cuenta como bloqueante. La misma lista sirve a las personas, al agente local y a la integración continua. |
| `.github/workflows/revision-agente.yml` | El flujo: `senales` ejecuta `npm test`; si pasa, `revisar` lanza Codex con el sandbox de solo lectura sobre el diff del pull request; `comentar` publica el informe. |

Decisiones del flujo que conviene conservar:

- El agente no tiene permiso de escritura en GitHub. Solo el trabajo `comentar` puede escribir en el pull request, y ese trabajo no ejecuta ningún agente.
- `persist-credentials: false`: el token de GitHub no queda en el repositorio que lee el agente.
- No corre en borradores ni en pull requests desde forks, que no reciben secretos.
- Si llega un empujón nuevo, la revisión anterior se cancela (`concurrency`).

## Practica en local primero

La lección propone revisar un cambio local antes de activar nada en GitHub:

```bash
sh herramientas/copia-de-trabajo.sh 08-revision-de-codigo-con-agentes/02-revision-automatica-en-pull-requests/proyecto ~/practicas/revision-pr
cd ~/practicas/revision-pr
```

En `src/cli.js`, cambia `` `comando desconocido: ${comando ?? "(ninguno)"}` `` por `"comando desconocido"` y ejecuta:

```bash
codex review --uncommitted
```

Comprueba que la respuesta habla de tu cambio. Con una rama, `codex review --base main` compara contra `main`. Deshaz el cambio con `git checkout -- src/cli.js`.

## Actívalo en GitHub

1. Usa un repositorio de pruebas tuyo, no uno de producción. Sube allí tu copia.
2. En Settings > Secrets and variables > Actions, crea el secreto `OPENAI_API_KEY` con una clave de API de OpenAI. La revisión consume tokens de esa clave en cada pull request.
3. Crea una rama con el cambio de arriba y abre un pull request contra `main`.
4. En la pestaña Actions verás los tres trabajos. Al terminar, el informe aparece como comentario en el pull request.

Antes de dejarlo activo en todos los pull requests, comprueba que las protecciones de la rama `main` siguen exigiendo la aprobación de una persona. El comentario del agente informa; no aprueba.

## Con los otros arneses

| Arnés | Cómo adaptarlo |
|---|---|
| Claude Code | Tiene una acción oficial para GitHub y revisión de código integrada; consulta su documentación. Sin acción, un paso con `claude -p` y la herramienta de lectura. |
| OpenCode | Un paso con `opencode run` y el agente `plan`; tú preparas el diff, como en este flujo. |
| Pi | Un paso con `pi -p --tools read,grep,find,ls`; tú preparas el diff. |

En los tres casos mantén la separación: el trabajo que ejecuta el agente solo lee, y otro trabajo sin agente publica el comentario.
