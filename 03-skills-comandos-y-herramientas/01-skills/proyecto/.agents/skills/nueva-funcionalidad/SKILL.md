---
name: nueva-funcionalidad
description: Usa esta skill al añadir una funcionalidad a la CLI de tareas.
---

1. Escribe una especificación breve con comportamiento y criterios observables.
2. Añade una prueba del comportamiento y ejecútala antes de implementarlo.
3. Confirma que falla por el comportamiento ausente; si falla por otra razón,
   corrige la prueba y vuelve a comprobarla.
4. Implementa el cambio mínimo y ejecuta `npm run check`.
5. Resume la prueba roja, las comprobaciones y los archivos modificados.
