# 9.4 Un agente en la integración continua

Lección en el campus: [9.4 Un agente en la integración continua](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/d6ce6dea-ba8c-40bb-b7b0-4b42aafcb425)

La integración continua completa de `tareas`: primero las comprobaciones que no necesitan criterio y, si pasan, la revisión del agente con la lista del repositorio. `proyecto/` trae el workflow, la lista y un script para hacer en local la misma revisión que hará la CI.

## Qué hay aquí

`proyecto/` parte de `tareas` con ESLint, Prettier y `npm run check`, y añade:

| Fichero | Para qué sirve |
|---|---|
| `docs/revision.md` | La lista de revisión: petición cumplida, pruebas, secretos y formato del hallazgo. |
| `scripts/revisar-cambio.sh` | La revisión local: guarda `git diff` en `.revision/cambio.diff` y pide a Codex, en solo lectura, el informe con la lista. |
| `.github/workflows/ci.yml` | Dos trabajos: `comprobar` ejecuta `npm run check`; `revisar` solo corre si el primero pasa, revisa el diff contra la rama base y guarda el informe como artefacto. |
| `.gitignore` | Añade `.revision/`. |

## Primero, en local

```bash
sh herramientas/copia-de-trabajo.sh 09-integracion-continua/04-un-agente-en-la-integracion-continua/proyecto ~/practicas/ci
cd ~/practicas/ci
printf '\nPara ejecutar las pruebas usa npm tset.\n' >> README.md
sh scripts/revisar-cambio.sh
```

El cambio tiene una errata en la orden (`tset`). En la lección, el revisor la señaló con fichero y motivo, y añadió que la línea repetía lo que ya explicaba el README. Deshaz el cambio con `git checkout -- README.md`.

## Después, en GitHub

1. Sube la copia a un repositorio de pruebas y crea el secreto `OPENAI_API_KEY`.
2. Crea una rama con el mismo cambio en el README y abre un pull request.
3. En Actions verás `comprobar` y, cuando termine en verde, `revisar`. El informe está en el paso "Mostrar el informe" y en el artefacto `informe-revision`.
4. Prueba el orden: introduce un `==` en `src/tareas.js`. `comprobar` falla y `revisar` no llega a ejecutarse, así que no gastas tokens en un cambio que no pasa las señales.

Si no tienes una clave para la CI, quédate con la revisión local y anota que el workflow está sin ejecutar.

## Decisiones del workflow

- El token de GitHub no queda en el repositorio (`persist-credentials: false`) y el job solo puede leer.
- Los pull requests desde forks no reciben secretos, así que `revisar` no corre para ellos; `comprobar` sí.
- El informe es un artefacto, no un comentario. Para comentarlo en el pull request, añade un trabajo separado con permiso de escritura y sin agente, como en la lección 8.2.
