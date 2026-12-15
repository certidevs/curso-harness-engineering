# 5.5 Conecta los guardarraíles de un repositorio

Lección en el campus: [5.5 Conecta los guardarraíles de un repositorio](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/f19fae8a-f014-47b2-94ec-28ceba1b3b69)

La cadena completa: el agente no puede tocar `scripts/verify.sh`, cada edición se formatea sola y ningún commit sale sin pasar lint, formato y pruebas. `proyecto/` reúne las piezas de las lecciones 5.2, 5.3 y 5.4 y un script que demuestra los tres bloqueos.

## Qué hay aquí

| Fichero | Pieza de la cadena |
|---|---|
| `eslint.config.js` y `package.json` | Lint, formato y la orden única `npm run check` (lección 5.2). |
| `.githooks/pre-commit` | Ejecuta `npm run check` antes de cada commit (lección 5.3). |
| `.claude/settings.json` y `.claude/hooks/` | Protege `scripts/verify.sh` y formatea tras cada edición del agente (lección 5.4). |
| `scripts/provocar-fallos.sh` | Provoca los tres fallos de la lección, intenta un commit con cada uno y restaura la copia. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 05-guardarrailes-automaticos/05-cadena-de-guardarrailes/proyecto ~/practicas/cadena
cd ~/practicas/cadena
git config core.hooksPath .githooks
npm run check
sh scripts/provocar-fallos.sh
```

Salida esperada del script:

```text
Bloqueado: lint (== en vez de ===)
Bloqueado: formato (espacios de más)
Bloqueado: prueba (expectativa cambiada)

Último commit: ... Punto de partida
```

`git status --short` sale vacío: el script deshace cada fallo. Si alguno aparece como `NO BLOQUEADO`, el hook no se está ejecutando; comprueba `git config core.hooksPath` y que `.githooks/pre-commit` es ejecutable.

Haz también los tres fallos a mano, como en la lección: verás en cada uno qué guardarraíl lo detecta y con qué mensaje. Recuerda volver a preparar (`git add`) el fichero corregido antes de reintentar el commit; si no, Git confirma la versión que preparaste antes de corregirla.

## El orden importa

`npm run check` ejecuta lint, formato y pruebas en ese orden y se para en el primer fallo. Los dos primeros tardan menos y sus mensajes son más concretos; las pruebas van al final porque son las más lentas. Si cambias el orden, el agente tardará más en recibir el error más fácil de corregir.

## Antes de compartir la cadena con tu equipo

- `core.hooksPath` es configuración local: cada persona lo activa en su clon. Explícalo en el README del proyecto.
- La integración continua repite `npm run check` (lección 9.4), porque cualquier hook local se puede saltar.
- Revisa los hooks como cualquier otro código: se ejecutan en el equipo de quien clona.
