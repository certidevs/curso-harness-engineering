# 10.2 Limpieza continua: lo que se degrada

Lección en el campus: [10.2 Limpieza continua: lo que se degrada](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/853f0b8d-a87b-4c3e-89b7-369a71c73ea5)

Lo que más se degrada en un arnés es lo que nadie ejecuta: el mapa cita una ruta que se movió, un script que se renombró. Muchas de esas comprobaciones no necesitan un agente. `proyecto/` trae un comprobador del mapa que las hace en milisegundos y sin coste.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `scripts/comprobar-mapa.mjs` | Lee `AGENTS.md` y `CLAUDE.md`, busca rutas (`docs/plan.md`, `@AGENTS.md`) y órdenes (`npm test`, `npm run algo`) y comprueba que existen en el repositorio y en `package.json`. Termina con código 1 si encuentra algo. |
| `AGENTS.md` y `CLAUDE.md` | El mapa de `tareas`, que ya cita el comprobador para que el agente lo use. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 10-medir-y-mantener/02-limpieza-continua/proyecto ~/practicas/limpieza
cd ~/practicas/limpieza
node scripts/comprobar-mapa.mjs
```

Resultado: `Mapa correcto en AGENTS.md, CLAUDE.md (rutas comprobadas: 4; órdenes: 1).`

Ahora la discrepancia de la lección. Añade al mapa una orden que no existe y vuelve a comprobar:

```bash
echo '- Ejecuta las pruebas con npm run pruebas-inexistentes.' >> AGENTS.md
node scripts/comprobar-mapa.mjs
```

```text
AGENTS.md:13: el script "pruebas-inexistentes" no está en package.json
```

Pide lo mismo a un agente de solo lectura y compara: en la lección, OpenCode encontró la misma discrepancia y propuso `npm test`.

```bash
opencode run --agent plan "Compara la orden de pruebas en AGENTS.md con package.json. Indica la discrepancia en dos frases, sin ejecutar órdenes ni modificar archivos."
```

Corrige solo esa línea, ejecuta `npm test` y revisa con `git diff` que el cambio no arrastra nada más.

## Script o agente

| Comprobación | Mejor con |
|---|---|
| Rutas y scripts que no existen | El script: exacto, gratuito y sin variación entre ejecuciones. |
| Una regla que ya no se cumple en el código | El agente: tiene que leer y entender. |
| Dos documentos que se contradicen | El agente, con la evidencia que cite revisada por ti. |

El comprobador encaja en el `pre-commit` (lección 5.3) o en la integración continua (lección 9.4). La rutina de la lección 10.3 lo ejecuta antes que al agente.
