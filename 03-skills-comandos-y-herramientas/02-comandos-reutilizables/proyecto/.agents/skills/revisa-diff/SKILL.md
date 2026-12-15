---
name: revisa-diff
description: Revisa los cambios pendientes de tareas y comunica posibles regresiones. Úsala cuando pidan revisar el diff o los cambios sin confirmar.
---

Revisa los cambios pendientes, incluidos los preparados para commit (`git diff` y `git diff --cached`).
Busca errores de comportamiento y pruebas que falten.
Si la petición indica un foco, céntrate en él.
Para cada hallazgo indica archivo, ubicación, consecuencia y cómo comprobarlo.
No modifiques archivos. Si no puedes revisar algo, dilo expresamente.
