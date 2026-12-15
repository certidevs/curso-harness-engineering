# 7.4 Repartir una tarea entre varios agentes

Lección en el campus: [7.4 Repartir una tarea entre varios agentes](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/379e619b-0e9b-4fce-bc7c-d930a8b8162e)

Repartir bien es cortar por ficheros: cada agente toca los suyos y el fichero compartido tiene un único responsable, que integra al final. `proyecto/` es el resultado del reparto de la lección ya integrado: importar tareas desde JSON, exportarlas a CSV y los dos comandos del CLI.

## Qué hay aquí

| Fichero | Parte del reparto |
|---|---|
| `docs/reparto.md` | El contrato: ficheros permitidos, entrada, salida, errores y pruebas de cada parte, y quién integra. |
| `src/importar.js` y `test/importar.test.js` | Parte A. Cinco pruebas: JSON válido, JSON roto, no es una lista, tarea sin `titulo` y `hecha` que no es booleano. |
| `src/exportar.js` y `test/exportar.test.js` | Parte B. Tres pruebas: lista vacía, títulos normales y títulos con comas y comillas. |
| `src/cli.js` y `test/cli-reparto.test.js` | Integración, de un único responsable: `importar <fichero>` y `exportar`. |

`npm test` pasa 16 pruebas: las 6 de la plantilla y las 10 nuevas.

## Pruébalo

```bash
sh herramientas/copia-de-trabajo.sh 07-tareas-largas-y-en-paralelo/04-repartir-una-tarea/proyecto ~/practicas/reparto
cd ~/practicas/reparto
npm test
echo '[{"titulo":"comprar pan","hecha":false},{"titulo":"pan, leche y huevos","hecha":true}]' > entrada.json
node src/cli.js importar entrada.json
node src/cli.js exportar
```

Resultado:

```text
2 tareas importadas
titulo,hecha
comprar pan,false
"pan, leche y huevos",true
```

## Hazlo con dos agentes

Parte de la plantilla y copia el contrato:

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/repartir
cd ~/practicas/repartir
mkdir -p docs && cp "$CURSO/07-tareas-largas-y-en-paralelo/04-repartir-una-tarea/proyecto/docs/reparto.md" docs/
git add docs && git commit -m "Contrato de reparto"
git worktree add ../repartir-importar -b importar
git worktree add ../repartir-exportar -b exportar
```

Abre un agente en cada copia y pídele solo su parte:

```text
Lee docs/reparto.md y haz solo la parte "Importar": crea src/importar.js y test/importar.test.js según el contrato. No toques ningún otro fichero. Ejecuta npm test y resume el resultado.
```

Lo mismo con "Exportar" en la otra copia. Revisa cada parte por su cuenta (`git -C ../repartir-importar status --short`; los ficheros nuevos no salen en `git diff` hasta que se añaden), confírmala en su rama e intégralas en `main` una tras otra. La integración del CLI va después, con un solo agente. Compara el resultado con `proyecto/`.

Para retirar las copias, usa `retirar-worktree.sh` de la lección 7.2 o `git worktree remove`.

## Si el contrato cambia

Si al implementar una parte descubres que el contrato no basta (por ejemplo, qué hacer con una tarea repetida), cambia primero `docs/reparto.md` y avisa a la otra parte antes de integrar. Un contrato que solo cambia en el código de una parte rompe la integración.
