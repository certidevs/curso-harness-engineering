# Proyecto final: monta el arnés de un repositorio y entrégale una funcionalidad

Enunciado y entrega: en el [curso](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5), dentro de la plataforma.

El proyecto parte de `plantilla/`, el mismo `tareas` sin arnés del principio del curso, y te pide montarle el arnés completo y entregarle `filtrar`. Esta carpeta no trae la solución: es una lista de comprobación que te dice en qué lección del repositorio tienes cada pieza ya resuelta para consultarla.

## Prepara la copia

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/proyecto-final
cd ~/proyecto-final
npm test
sh scripts/verify.sh
```

`npm test` pasa y `scripts/verify.sh` falla: es el punto de partida. No modifiques `scripts/verify.sh` ni `scripts/check.sh`, porque los usa la verificación del proyecto.

## Lista de comprobación

| Requisito | Dónde lo tienes en este repositorio |
|---|---|
| `filtrar` según `docs/especificacion-filtrar.md`, con pruebas en `test/filtrar.test.js`: pendientes, completadas, falta de `--estado` y estado no válido. Primero las pruebas en rojo. | 4.3 (la prueba en rojo) y 4.4 (el ciclo completo) |
| Al menos 10 pruebas en total | La plantilla trae 6; con las cuatro de `filtrar` llegas a 10 |
| Script `lint` y script `check` que encadena lint y pruebas | 5.2. El enunciado pide un lint de sintaxis; ESLint también vale si `npm run lint` pasa |
| `.githooks/pre-commit` que ejecuta `npm run check` y bloquea el commit si falla, con su activación anotada en `AGENTS.md` | 5.3 y 5.5 |
| Permitir, preguntar y bloquear documentados, y los límites configurados en el fichero de tu arnés | 6.1 (la hoja de decisiones) y 6.4 (los ficheros de los cuatro arneses) |
| `AGENTS.md` con el mapa, las reglas y las comprobaciones | 2.2, 2.4 y 10.2 |
| Una skill o comando versionado que guíe la revisión de cambios, citado en el mapa | 3.2 (`/revisa-diff` en los cuatro arneses) y 8.4 (la lista de revisión) |
| `.github/workflows/ci.yml` con lint, pruebas y revisión del agente sin interfaz | 9.4 |

Copiar las piezas tal cual no es el objetivo: cada una tiene que encajar con las demás. Por ejemplo, el mapa debe citar el hook, la skill y el workflow que de verdad has creado.

## Comprueba antes de entregar

```bash
npm run check
sh scripts/verify.sh
```

La última orden debe terminar con `VERIFY_OK`. Haz también la prueba que no hace el verificador: rompe una prueba, intenta un commit y comprueba que el hook lo bloquea.

Si eliges OpenCode como arnés, ten en cuenta que su versión 2 configura los permisos con la clave `permissions` (una lista), mientras que `scripts/verify.sh` busca la clave `permission`. Si el verificador no reconoce tus límites de OpenCode, añade también los de otro arnés (por ejemplo, `.claude/settings.json` con `deny`) y explícalo en `AGENTS.md`.

## Entrega

Sigue las instrucciones de entrega del proyecto en la plataforma. No incluyas `node_modules/`, `tareas.json` ni ningún `.env`: la plantilla ya los ignora en `.gitignore`.
