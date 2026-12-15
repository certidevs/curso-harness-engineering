# 7.5 Dos tareas en paralelo de principio a fin

Lección en el campus: [7.5 Dos tareas en paralelo de principio a fin](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/1732f9cc-7b55-4029-b20e-2659085e79f5)

Dos tareas independientes, dos worktrees, dos agentes trabajando a la vez y una integración ordenada. `proyecto/` es el resultado de la sesión de la lección: `ordenar` y `contar` integrados en `main` y conectados al CLI. `dos-frentes.sh` repite la parte paralela por ti.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `proyecto/src/orden.js` y `proyecto/test/orden.test.js` | El primer frente: ordena por título con el orden alfabético español (`árbol`, `Nube`, `Ñandú`, `Zumo`) sin mutar la lista original. |
| `proyecto/src/contar.js` y `proyecto/test/contar.test.js` | El segundo frente: cuenta pendientes y completadas. |
| `proyecto/src/cli.js` y `proyecto/test/cli-paralelo.test.js` | La integración: comandos `ordenar` y `contar`, hecha después y por un solo agente. |
| `dos-frentes.sh` | Crea los dos worktrees, lanza un agente sin interfaz en cada uno a la vez, espera a los dos y te enseña qué ha cambiado en cada copia. |

## Pruébalo

```bash
sh herramientas/copia-de-trabajo.sh 07-tareas-largas-y-en-paralelo/05-dos-tareas-en-paralelo/proyecto ~/practicas/paralelo
cd ~/practicas/paralelo
npm test
node src/cli.js anadir Zumo
node src/cli.js anadir Árbol
node src/cli.js hecho 1
node src/cli.js ordenar
node src/cli.js contar
```

`npm test` pasa 11 pruebas. Las dos últimas órdenes imprimen:

```text
2. Árbol [pendiente]
1. Zumo [hecha]
pendientes: 1, completadas: 1
```

## Hazlo en paralelo

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/frentes
cd ~/practicas/frentes
sh "$CURSO/07-tareas-largas-y-en-paralelo/05-dos-tareas-en-paralelo/dos-frentes.sh"
```

Usa Claude Code por defecto; pasa `codex` como argumento para usar Codex. Los agentes pueden ejecutar `npm test`: en la sesión de la lección no tenían ese permiso y los dos terminaron sin haber probado su trabajo, que es justo lo que no quieres en una tarea desatendida.

Después, cada paso por separado:

```bash
# 1. Revisar y confirmar cada frente en su rama
git -C ../frentes-orden add -A && git -C ../frentes-orden commit -m "Añadir orden"
git -C ../frentes-contar add -A && git -C ../frentes-contar commit -m "Añadir contar"

# 2. Integrar en orden: el primero entra tal cual; el segundo se actualiza sobre main antes de entrar
git merge --no-edit orden
git -C ../frentes-contar rebase main
git merge --no-edit contar
npm test

# 3. Retirar las copias
git worktree remove ../frentes-orden
git worktree remove ../frentes-contar
rm -f .resultado-orden.txt .resultado-contar.txt
```

Antes de confirmar cada frente, lee su diff y ejecuta tú `npm test` en esa copia. Al final, pide a un solo agente la integración en el CLI, como en la lección:

```text
Conecta los comandos ordenar y contar en src/cli.js usando las funciones existentes y listar(). Añade pruebas de interfaz en test/cli-paralelo.test.js. No toques otros archivos. Ejecuta npm test y resume el resultado.
```
