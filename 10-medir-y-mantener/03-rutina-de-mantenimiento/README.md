# 10.3 Una rutina de mantenimiento del arnés

Lección en el campus: [10.3 Una rutina de mantenimiento del arnés](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/ffa75b8c-5636-470c-8f3a-2547cc343917)

La rutina junta lo del módulo: medir, contrastar el mapa, corregir en pequeño y anotar. `proyecto/` la deja montada: la lista de la pasada, el comprobador del mapa, un registro con la primera fila y el workflow semanal que primero comprueba sin agente y después revisa con él.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `docs/mantenimiento.md` | La lista de la pasada: dos comprobaciones sin agente, dos con agente y cómo se informa. |
| `docs/registro-de-mantenimiento.md` | Una fila por pasada, con la de la lección: la ruta rota del mapa, su evidencia y su corrección. |
| `scripts/comprobar-mapa.mjs` | El comprobador de la lección 10.2. |
| `.github/workflows/rutina-semanal.yml` | Cada lunes: `sin-agente` ejecuta el comprobador y las pruebas; si pasan, `con-agente` sigue la lista con Codex en solo lectura y guarda el informe. |
| `AGENTS.md` y `CLAUDE.md` | El mapa, que cita el comprobador. |

## Haz una pasada a mano

```bash
sh herramientas/copia-de-trabajo.sh 10-medir-y-mantener/03-rutina-de-mantenimiento/proyecto ~/practicas/rutina
cd ~/practicas/rutina
node scripts/comprobar-mapa.mjs
npm test
pi -p --tools read,grep,find,ls "Sigue las comprobaciones con agente de docs/mantenimiento.md e informa como indica ese fichero. No modifiques archivos."
```

Mide esa petición con el script de la lección 10.1 si quieres anotar tokens y coste. Comprueba cada hallazgo antes de anotarlo y añade tu fila a `docs/registro-de-mantenimiento.md`.

Para ensayar una corrección, rompe una ruta del mapa, deja que el comprobador la señale y corrígela en un commit propio:

```bash
sed -i.bak 's@docs/especificacion-filtrar.md@docs/no-existe.md@' AGENTS.md && rm AGENTS.md.bak
node scripts/comprobar-mapa.mjs
git checkout -- AGENTS.md
```

## Actívala en GitHub

1. Sube la copia a un repositorio de pruebas y crea el secreto `OPENAI_API_KEY`.
2. Lánzala a mano (Actions > Rutina semanal > Run workflow) y comprueba los dos trabajos.
3. Si `sin-agente` falla, `con-agente` no se ejecuta: el fallo del mapa se ve sin gastar tokens.

No declares que la rutina funciona hasta haberla ejecutado al menos una vez. Si más adelante quieres que proponga correcciones como pull request, hazlo en un trabajo aparte, sin agente y con revisión humana obligatoria.
