# 2.3 La documentación como registro del sistema

Lección en el campus: [2.3 La documentación como registro del sistema](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/d2aae42e-9018-4820-9508-807debd752c4)

El mapa no contiene el detalle: lo enlaza. `proyecto/` amplía el mapa de la lección anterior con la referencia oficial de `node:test` y añade el primer registro de decisión del proyecto.

## Qué hay aquí

| Fichero | Qué cambia |
|---|---|
| `AGENTS.md` | Dos líneas nuevas: la documentación oficial de `node:test` y la carpeta de decisiones. |
| `docs/decisiones/ejecutor-pruebas.md` | Registro de decisión con contexto, decisión y consecuencias: por qué el proyecto usa el ejecutor de pruebas de Node y qué implica para quien escribe pruebas. |
| `CLAUDE.md`, `test/AGENTS.md`, `test/CLAUDE.md` | Los de la lección 2.2, sin cambios. |

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 02-contexto-e-instrucciones/03-la-documentacion-como-registro/proyecto ~/practicas/registro
cd ~/practicas/registro
```

Comprueba que cada ruta y enlace del mapa lleva a donde dice:

```bash
ls docs/especificacion-filtrar.md docs/decisiones/ejecutor-pruebas.md
curl -sI https://nodejs.org/docs/latest/api/test.html | head -1
```

Después, en una sesión nueva:

```text
Localiza la especificación del filtro y explica qué documento consultarías para escribir una prueba, sin modificar archivos.
```

La respuesta debe llevarte a `docs/especificacion-filtrar.md` y a la documentación de `node:test`. Si el agente cita otra dirección de Node.js, compárala con la del mapa antes de usarla.

## Ensaya una ruta rota

Cambia en tu copia la ruta de la especificación por otra que no exista, repite la pregunta y observa qué hace el agente. Corrígela con `git checkout -- AGENTS.md`. La lección 10.2 trae un script que detecta estas rutas rotas sin necesidad de agente.
