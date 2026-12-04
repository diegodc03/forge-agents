---
name: implementar
description: Tercer paso del flujo SDD de Forge. Ejecuta las tareas de un plan aprobado delegando cada una en el agente y el modelo de la tabla, con pruebas y revisión después de cada tarea.
argument-hint: "<NNN-nombre> [T<n>]"
---

# /implementar: ejecutar un plan aprobado

Argumentos: $ARGUMENTS

1. Abre `specs/<carpeta>/plan.md`. Si su estado no es `aprobada`, dilo y para.
2. Lee `tasks.md`. Si se indicó una tarea (`T3`), ejecuta solo esa; si no, la primera pendiente cuyas dependencias estén hechas, y sigue en orden.
3. Para cada tarea:
   1. Delega en el **agente** de la tarea, pasando como modelo de la invocación el **modelo** indicado en la tarea. Pégale el texto de esa tarea (no el `tasks.md` entero) y dile que lea `docs/MAPA.md` si existe y lo que indica **Leer:**; el resto solo si le hace falta.
   2. Pruebas: en riesgo **bajo**, ejecuta tú el comando del criterio de hecho. En riesgo medio o alto, delega en **test-engineer**.
   3. Delega en **reviewer** con el diff de la tarea y el modelo de **Revisión:**, con las mismas indicaciones de lectura.
   4. Si la tarea es de **riesgo alto**, delega otra vez en **reviewer** como segunda opinión, con el modelo de "Segunda revisión" y sin pasarle el primer veredicto. Si los dos veredictos no coinciden, muestra ambos al usuario y que decida.
   5. Si el revisor dice `NO PASA` o fallan las pruebas, devuelve los hallazgos al agente de la tarea. Si su modelo era `haiku`, desde el primer fallo repítela con `sonnet`, anótalo en la tarea y avisa al usuario. Como máximo dos vueltas; después, para y pregunta al usuario.
   6. Si todo pasa, marca la tarea como `- [x]` con la fecha y haz un commit con mensaje `T<n>: <título>` (sin push).
4. Salvo ese paso de `haiku` a `sonnet`, si una tarea parece necesitar otro modelo u otro agente, no lo cambies: explícalo y pregunta. En planes sin **Revisión:** o **Leer:**, usa el modelo por defecto del revisor, delega en test-engineer y pasa las rutas de spec, plan y ADR.
5. Si una tarea requiere una acción de nivel superior al permitido en `.forge/forge.toml`, para y explícalo.
6. Al terminar todas las tareas, pide a **test-engineer** la verificación final del plan y propone `/retro <carpeta>`.

Informa al usuario de forma breve después de cada tarea: qué se hizo, pruebas y veredicto del revisor.

Cada 3 o 4 tareas, y al terminar, propón al usuario hacer `/clear`: el estado queda en `tasks.md` y se retoma con `/implementar`.
