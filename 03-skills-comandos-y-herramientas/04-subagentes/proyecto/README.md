# tareas

CLI de tareas de práctica del curso de harness engineering. Comandos: `anadir`, `listar`, `hecho`, `filtrar`.

## Cómo se ejecuta

```bash
npm test
node src/cli.js anadir "comprar pan"
node src/cli.js listar
node src/cli.js hecho 1
node src/cli.js filtrar --estado hecha
```

## Estado de esta copia

Es la plantilla con `filtrar` ya implementado según `docs/especificacion-filtrar.md`. Lo que se añade encima (guardarraíles, permisos, instrucciones o integración continua) depende de la lección: el `README.md` de su carpeta lo explica.

## scripts/

`scripts/check.sh` y `scripts/verify.sh` los usa la verificación del proyecto: no los modifiques.
