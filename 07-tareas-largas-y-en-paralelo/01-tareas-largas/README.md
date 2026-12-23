# 7.1 Tareas largas: memoria entre sesiones

Lección en el campus: [7.1 Tareas largas: memoria entre sesiones](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/814a2d80-9de8-4de1-b17a-291cd8289bfe)

Una tarea que no cabe en una sesión necesita memoria fuera del modelo: un plan con casillas, un registro de progreso con evidencia y un arranque que comprueba el estado antes de editar. `proyecto/` es la plantilla con esos tres ficheros listos para la primera sesión.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `proyecto/docs/plan.md` | Las cuatro casillas de `filtrar`. Una casilla solo se marca cuando el comando funciona de principio a fin. |
| `proyecto/docs/progreso.md` | El estado inicial: orden de prueba, bloqueos y siguiente paso. Cada sesión lo actualiza al terminar. |
| `proyecto/scripts/iniciar.sh` | Ejecuta `npm test` con `set -e`: si algo está roto, la sesión empieza sabiéndolo. |
| `progreso-tras-la-primera-sesion.md` | Cómo quedó `docs/progreso.md` después de la primera sesión de la lección, para comparar con el tuyo. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 07-tareas-largas-y-en-paralelo/01-tareas-largas/proyecto ~/practicas/relevo
cd ~/practicas/relevo
git checkout -b filtrar
sh scripts/iniciar.sh
```

Primera sesión:

```text
Lee docs/plan.md, docs/progreso.md, scripts/iniciar.sh y docs/especificacion-filtrar.md. Añade solo una prueba del comando filtrar para las tareas pendientes, sin implementar todavía el comando. Ejecuta npm test y anota en docs/progreso.md el resultado real y lo que queda. No marques ninguna casilla.
```

Revisa lo que ha hecho, compara su `docs/progreso.md` con `progreso-tras-la-primera-sesion.md` y confirma el avance:

```bash
git add -A && git commit -m "Prueba de filtrar pendiente, en rojo"
```

Segunda sesión, nueva, sin copiar el historial:

```text
Lee docs/plan.md y docs/progreso.md, revisa git log y git status y explica qué falta antes de editar.
```

Si su explicación coincide con lo que dice el registro y con lo que muestra Git, el relevo funciona. Si se inventa un avance que no está anotado, el registro necesita más detalle.

## Reglas del registro

- Anota lo que se ejecutó y su resultado, no lo que se pretendía.
- Un rojo esperado se anota como pendiente, no como éxito.
- Cada avance acaba en un commit: Git es la otra mitad de la memoria.
