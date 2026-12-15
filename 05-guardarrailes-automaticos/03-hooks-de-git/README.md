# 5.3 Hooks: comprobar antes de cada commit

Lección en el campus: [5.3 Hooks: comprobar antes de cada commit](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/ac06b884-a81e-4b50-b690-a1e4076b6186)

Un hook de Git ejecuta una orden en un momento fijo, la haga una persona o un agente. `proyecto/` añade al proyecto de la lección 5.2 un `pre-commit` que impide crear un commit si `npm run check` falla.

## Qué hay aquí

| Fichero | Qué aporta |
|---|---|
| `.githooks/pre-commit` | Ejecuta `npm run check`. Si termina con error, Git cancela el commit. |
| El resto | El proyecto de la lección 5.2: ESLint, Prettier y `npm run check`. |

Los hooks de Git viven en `.git/hooks`, que no se versiona. Por eso el hook está en `.githooks/` y hay que indicar a Git que lo use. Es un paso por copia, y no se hace solo a propósito: un repositorio no debe poder ejecutar código en tu equipo sin que lo actives.

## Cómo usarlo

```bash
sh herramientas/copia-de-trabajo.sh 05-guardarrailes-automaticos/03-hooks-de-git/proyecto ~/practicas/hooks-git
cd ~/practicas/hooks-git
git config core.hooksPath .githooks
```

En Windows con Git Bash funciona igual. Si Git avisa de que el hook no es ejecutable, ejecuta `chmod +x .githooks/pre-commit`.

## Comprueba que frena

Rompe una prueba e intenta confirmar el cambio:

```bash
sed -i.bak 's/assert.equal(listar().length, 2)/assert.equal(listar().length, 3)/' test/tareas.test.js && rm test/tareas.test.js.bak
git add test/tareas.test.js
git commit -m "prueba temporal"
git log -1 --oneline
```

El hook ejecuta `npm run check`, la prueba falla y el commit no se crea: `git log` sigue mostrando `Punto de partida`. El cambio sigue preparado; deshazlo:

```bash
git restore --staged test/tareas.test.js
git checkout -- test/tareas.test.js
```

## Lo que este guardarraíl no cubre

`git commit --no-verify` se salta el hook, y un agente con permiso para ejecutar órdenes puede usarlo. Dos defensas: niega esa orden en los permisos del agente (lección 6.4) y repite la comprobación en la integración continua (lección 9.4).
