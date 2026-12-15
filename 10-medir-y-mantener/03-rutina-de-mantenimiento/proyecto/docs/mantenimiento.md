# Mantenimiento del arnés

Lista de la pasada semanal. La lee el workflow `.github/workflows/rutina-semanal.yml` y la sigue quien haga la pasada a mano.

## Comprobaciones sin agente

1. `node scripts/comprobar-mapa.mjs`: rutas y scripts que cita el mapa.
2. `npm test`: la suite en verde.

## Comprobaciones con agente

1. Que cada instrucción de `AGENTS.md` siga siendo cierta en el código, no solo que sus rutas existan.
2. Que `docs/especificacion-filtrar.md` y las pruebas de `test/` digan lo mismo.

## Cómo se informa

- Cada hallazgo, con fichero, línea, texto que falla y cómo comprobarlo.
- Si no hay hallazgos, se dice.
- Si una comprobación no se ha podido hacer, se dice cuál y por qué: no es lo mismo que no encontrar nada.

## Después de cada pasada

Se anota en `docs/registro-de-mantenimiento.md` y se abre una propuesta pequeña por cada hallazgo comprobado.
