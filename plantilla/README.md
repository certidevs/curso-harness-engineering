# tareas

CLI de tareas de práctica del curso de harness engineering. Comandos: `anadir`, `listar`, `hecho`.

## Cómo se ejecuta

```bash
npm test
node src/cli.js anadir "comprar pan"
node src/cli.js listar
node src/cli.js hecho 1
```

## Qué le falta

El repositorio funciona, pero no tiene arnés: la funcionalidad `filtrar` de `docs/especificacion-filtrar.md` está especificada y sin implementar, la suite no la cubre, no hay guardarraíles locales, ni configuración de permisos para agentes, ni mapa del repositorio, ni integración continua. Ese trabajo es del proyecto.

## scripts/

`scripts/check.sh` y `scripts/verify.sh` los usa la verificación del proyecto: no los modifiques.
