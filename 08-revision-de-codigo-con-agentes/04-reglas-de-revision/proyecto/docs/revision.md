# Lista de revisión

Cada regla lleva su severidad. Una regla bloqueante incumplida impide integrar; una sugerencia se comenta y decide quien escribió el cambio.

- Bloqueante: filtrar acepta pendiente y hecha, según la especificación.
- Bloqueante: faltan --estado y estado no válido conservan sus errores.
- Bloqueante: las pruebas cubren los estados y los errores.
- Sugerencia: documentar cambios que faciliten el uso.

## Cómo se escribe un hallazgo

Fichero y línea, regla que se rompe, efecto para quien usa la CLI y severidad. Si no hay hallazgos, se dice.

## Cuándo se cambia esta lista

- Cuando un fallo llega a `main` sin que ninguna regla lo detectara: se añade la regla que lo habría parado.
- Cuando una regla solo produce falsos positivos: se reescribe o se retira.
- Cada cambio de la lista va en su propio commit, para que se pueda revisar.
