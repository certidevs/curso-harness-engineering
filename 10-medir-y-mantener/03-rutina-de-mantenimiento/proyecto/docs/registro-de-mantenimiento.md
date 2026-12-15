# Registro de mantenimiento

Una fila por pasada. Si un dato no está disponible, se escribe "no disponible", nunca un cero.

| Fecha | Quién o qué | Hallazgos | Evidencia | Propuesta | Tokens | Coste estimado | Revisión |
|---|---|---|---|---|---|---|---|
| 2026-12-15 | Pi, a mano | `AGENTS.md` citaba `docs/no-existe.md` | `node scripts/comprobar-mapa.mjs` lo señala en la línea del mapa | Cambiar la ruta por `README.md`; `npm test` en verde tras el cambio | no disponible | no disponible | Revisado: corrección de una línea, sin otros cambios en el diff |

## Criterio de acierto

Una pasada acierta si cada hallazgo se puede reproducir con la evidencia anotada y no se queda ninguna comprobación de `docs/mantenimiento.md` sin hacer ni explicar.
