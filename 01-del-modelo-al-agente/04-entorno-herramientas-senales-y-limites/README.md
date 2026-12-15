# 1.4 Entorno, herramientas, señales y límites

Lección en el campus: [1.4 Entorno, herramientas, señales y límites](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/baeb3298-c21a-4519-9f2d-df00c3284cf5)

La práctica de la lección es clasificar lo que rodea a `tareas` en entorno, herramientas, señales y límites, y elegir el primer límite que configurarías. Aquí tienes esa clasificación hecha.

## Qué hay aquí

- `piezas-de-tareas.md`: las cuatro piezas de la plantilla en tablas, qué cubre cada señal, el límite que falta y cómo se configura en Claude Code, Codex, OpenCode y Pi.

## Cómo usarlo

Haz primero tu tabla con la plantilla delante:

```bash
cd plantilla
npm test
cat package.json
```

`npm test` termina con `# pass 6` y `# fail 0`; el script `test` de `package.json` explica qué se ejecuta. Después compara tu tabla con `piezas-de-tareas.md`. Si en tu versión aparece "no modificar `scripts/verify.sh`" como límite, revísalo: está escrito en el README, así que es una guía que el agente puede incumplir. Un límite lo aplica el arnés o el entorno.
