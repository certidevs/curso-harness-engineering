# Qué revisa el agente y qué revisa una persona

| Lo revisa el agente | Lo decide una persona |
|---|---|
| Que el cambio cumple la especificación escrita (`docs/especificacion-filtrar.md`) | Si la especificación pedía lo correcto |
| Casos sin prueba: un mensaje de error cambiado, una rama nueva sin cubrir | Qué riesgo se acepta sin prueba y por qué |
| Errores locales: un mensaje que pierde información, una condición invertida, código que no se alcanza | Cambios de diseño: nombres públicos, formato de datos, compatibilidad con quien ya usa el CLI |
| Reglas mecánicas de `docs/revision.md` | Las reglas que aún no están escritas |
| Secretos o rutas personales en el diff | Permisos, credenciales y cualquier cosa que salga del repositorio |
| Coherencia con el resto del código que puede leer | El contexto que no está en el repositorio: el cliente, el plazo, otra rama en curso |

## Cómo se lee un hallazgo

Un hallazgo útil tiene fichero, línea, efecto para quien usa el programa y una forma de reproducirlo. Si le falta algo de eso, pídelo antes de corregir. Si el revisor no ha podido ejecutar las pruebas, el hallazgo es una hipótesis: compruébala.

## Lo que la revisión del agente no sustituye

- Ejecutar tú las pruebas: el revisor de solo lectura no puede.
- Leer el diff completo: el revisor ve lo que le das, y un cambio grande se resume con pérdidas.
- Decidir si el cambio se integra: el agente informa, una persona aprueba.
