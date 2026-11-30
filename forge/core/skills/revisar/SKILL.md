---
name: revisar
description: Revisión de código bajo demanda con el subagente reviewer. Úsala cuando el usuario pida revisar cambios, un diff, una rama o una carpeta.
argument-hint: "[NNN-nombre | rama | ruta]"
---

# /revisar: revisión independiente

Alcance: $ARGUMENTS

1. Determina qué revisar: si es una spec, el diff de sus commits; si es una rama, el diff contra la rama principal; si es una ruta, esos archivos; si no hay argumento, los cambios sin confirmar (`git diff` y `git diff --staged`).
2. Delega en **reviewer** pasando el alcance y, si existe, la spec y el plan relacionados.
3. Muestra el veredicto y los hallazgos ordenados por gravedad. No apliques arreglos salvo que el usuario lo pida.
