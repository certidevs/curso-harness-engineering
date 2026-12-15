# 9.2 Agentes en GitHub Actions y GitLab CI

Lección en el campus: [9.2 Agentes en GitHub Actions y GitLab CI](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/933a89ba-939e-499a-94ad-e3915805d85e)

Un agente en la integración continua es un paso más del job: obtiene el código, recibe una petición acotada, trabaja con permisos mínimos y deja su resultado en un sitio que una persona pueda revisar. `proyecto/` trae el mismo informe de solo lectura para GitHub Actions y para GitLab CI.

## Qué hay aquí

| Fichero | Plataforma | Qué hace |
|---|---|---|
| `.github/workflows/revision-tareas.yml` | GitHub Actions | Se lanza a mano. Codex revisa `package.json` con el sandbox de solo lectura y el informe queda en el log y como artefacto durante siete días. |
| `.gitlab-ci.yml` | GitLab CI | Se lanza a mano. Instala Pi en una imagen de Node, lo limita a herramientas de lectura y guarda el informe como artefacto. |

Los dos solo leen: el token de GitHub no queda en el repositorio (`persist-credentials: false`) y el job no tiene permiso para escribir en él.

## GitHub Actions

1. Sube una copia del proyecto a un repositorio de pruebas tuyo.
2. Crea el secreto `OPENAI_API_KEY` en Settings > Secrets and variables > Actions.
3. En Actions, elige "Revisión de tareas" y pulsa Run workflow.
4. Abre el job: el paso "Mostrar el informe" enseña la respuesta, y el artefacto `revision` la conserva.

Con Claude Code, la alternativa es su acción oficial, `anthropics/claude-code-action`, que tiene su propia configuración de aplicación y credenciales: consulta su documentación. Con OpenCode o Pi, usa la CLI en un paso de shell, como en el fichero de GitLab.

## GitLab CI

1. Sube la copia a un proyecto de GitLab de pruebas.
2. En Settings > CI/CD > Variables, crea una variable enmascarada y protegida con la clave de tu proveedor (`ANTHROPIC_API_KEY`, `OPENAI_API_KEY` u otra de las que admite Pi) y otra, `PI_MODELO`, con el modelo que quieras usar.
3. En Build > Pipelines, pulsa Run pipeline.

`--tools read,grep,find,ls` limita las herramientas integradas de Pi; no es un sandbox del sistema. El runner debe estar aislado y no recibir más secretos que el del proveedor.

## Si el job falla

- Sin informe y con error de autenticación: el secreto no existe o no llega al job. En GitLab, una variable protegida solo llega a ramas protegidas.
- El informe existe pero habla de otra cosa: revisa la petición y qué ficheros obtuvo el checkout.
- Un YAML guardado no es una integración comprobada: hasta que no lo ejecutes, anótalo como pendiente.
