# 8.1 Qué revisa el agente y qué revisa una persona

Lección en el campus: [8.1 Qué revisa el agente y qué revisa una persona](https://app.certidevs.com/cursos/d0f8bc69-dae4-4044-88d8-4ea962c217a5/leccion/8184851c-6b63-484f-a0aa-589ab054cc9d)

El agente revisa bien lo que está escrito y se puede comprobar leyendo; una persona decide lo que depende de contexto, riesgo o diseño. Esta carpeta trae ese reparto por escrito y un script para pedir una revisión de solo lectura sobre tus cambios pendientes.

## Qué hay aquí

| Fichero | Para qué sirve |
|---|---|
| `reparto-de-la-revision.md` | Qué revisa el agente, qué decide una persona, cómo se lee un hallazgo y qué no sustituye la revisión automática. |
| `revisar-en-solo-lectura.sh` | Guarda `git diff` en `.revision/diff.txt` y pide la revisión a Pi (por defecto), Claude Code o Codex, en solo lectura. |

## Cómo usarlo

Reproduce el cambio de la lección: el mensaje de comando desconocido pierde el nombre del comando.

```bash
sh herramientas/copia-de-trabajo.sh plantilla ~/practicas/revisar
cd ~/practicas/revisar
echo ".revision/" >> .gitignore && git commit -qam "Ignorar instantáneas de revisión"
```

En `src/cli.js`, cambia `` `comando desconocido: ${comando ?? "(ninguno)"}` `` por `"comando desconocido"` y lanza la revisión:

```bash
sh "$CURSO/08-revision-de-codigo-con-agentes/01-que-revisa-el-agente-y-que-una-persona/revisar-en-solo-lectura.sh"
```

En la lección, el revisor señaló que el mensaje ya no dice qué comando se rechazó y que ninguna prueba cubre ese mensaje. Ahora haz tu parte: decide si el cambio era intencionado, ejecuta `npm test` (pasa, porque nada prueba ese mensaje) y decide qué prueba falta. Deshaz el cambio con `git checkout -- src/cli.js`.

Pasa `claude` o `codex` como argumento para usar otro arnés.
