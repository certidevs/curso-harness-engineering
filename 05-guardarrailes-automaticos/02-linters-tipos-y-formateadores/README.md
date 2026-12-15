# 5.2 Linters, tipos y formateadores

Lección en el campus: [5.2 Linters, tipos y formateadores](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/b0a56d6a-24da-41c4-a896-fed49e573064)

El lint y el formateador convierten errores mecánicos en un mensaje que el agente sabe corregir. `proyecto/` es la plantilla con ESLint, Prettier y la orden única `npm run check`.

## Qué hay aquí

| Fichero | Qué aporta |
|---|---|
| `eslint.config.js` | Una regla del proyecto: prohíbe `==` y explica en el propio mensaje qué hacer en su lugar. |
| `package.json` | ESLint y Prettier como dependencias de desarrollo y cuatro scripts: `lint`, `format`, `format:check` y `check`. |
| `src/` y `test/` | Los de la plantilla, ya formateados con Prettier para que `format:check` pase desde el principio. |

`npm run check` ejecuta en orden `npm run lint`, `npm run format:check` y `npm test`, y se detiene en el primero que falle.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 05-guardarrailes-automaticos/02-linters-tipos-y-formateadores/proyecto ~/practicas/lint
cd ~/practicas/lint
npm run check
```

El script de copia ya ha ejecutado `npm install`. Si copias la carpeta a mano, ejecútalo tú antes.

## Provoca el error

En `src/tareas.js`, cambia el primer ` === ` por ` == ` y ejecuta:

```bash
npm run lint
```

ESLint señala el fichero, la línea y el mensaje `Usa === y convierte los tipos de forma explícita si hace falta.` Ese mensaje está escrito para quien lo lee, que muchas veces será el agente: no solo dice qué está mal, también qué hacer. Deshazlo con `git checkout -- src/tareas.js`.

Para el formato, desordena la sangría de cualquier fichero de `src/`, ejecuta `npm run format:check` (falla y nombra el fichero) y después `npm run format` (lo corrige).

## Tipos

`tareas` es JavaScript sin tipos. En un proyecto TypeScript añadirías `tsc --noEmit` a `check`, antes de las pruebas: el comprobador de tipos es otro guardarraíl con mensajes que el agente puede leer.
