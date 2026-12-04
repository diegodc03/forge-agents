---
name: implementar
description: Tercer paso del flujo SDD de Forge. Ejecuta las tareas de un plan aprobado delegando cada una en el agente y el modelo de la tabla, con pruebas y revisión según el riesgo, por tarea o por bloque.
argument-hint: "<NNN-nombre> [T<n>]"
---

# /implementar: ejecutar un plan aprobado

Argumentos: $ARGUMENTS

1. Abre `specs/<carpeta>/plan.md`. Si su estado no es `aprobada`, dilo y para.
2. Lee `tasks.md`. Si se indicó una tarea (`T3`), ejecuta solo esa; si no, la primera pendiente cuyas dependencias estén hechas, y sigue en orden.
3. Para cada tarea:
   1. Delega en el **agente** de la tarea, pasando como modelo de la invocación el **modelo** indicado en la tarea. Pégale el texto de esa tarea y las reglas comunes (no el `tasks.md` entero) y dile que lea `docs/MAPA.md` si existe y lo que indica **Leer:**; si cita una sección, que la localice con Grep y lea solo ese tramo. El resto solo si le hace falta.
   2. Pruebas: ejecuta tú el comando del criterio de hecho. En riesgo **alto**, delega además en **test-engineer**.
   3. En riesgo **medio o alto**, delega en **reviewer** con el diff de la tarea y el modelo de **Revisión:**. En riesgo bajo, la revisión espera al cierre del bloque.
   4. Si la tarea es de **riesgo alto**, delega otra vez en **reviewer** como segunda opinión, con el modelo de "Segunda revisión" y sin pasarle el primer veredicto. Si los dos veredictos no coinciden, muestra ambos al usuario y que decida.
   5. Si el revisor dice `NO PASA` o fallan las pruebas, devuelve los hallazgos al agente de la tarea. Si su modelo era `haiku`, desde el primer fallo repítela con `sonnet`, anótalo en la tarea y avisa al usuario. Como máximo dos vueltas; después, para y pregunta al usuario.
   6. Si todo pasa, marca la tarea como `- [x]` con la fecha y haz un commit con mensaje `T<n>: <título>` (sin push y sin líneas `Co-Authored-By`; pide lo mismo a los agentes).
4. **Cierre de bloque**, cuando todas sus tareas están hechas y siempre antes de una puerta del usuario o del final:
   1. Si el bloque tiene tareas de riesgo medio o alto, delega una vez en **test-engineer** para todo el bloque.
   2. Si tiene tareas de riesgo bajo, delega una vez en **reviewer** con el diff de sus commits y el modelo de **Revisión:** más alto entre ellas.
   3. Los fallos vuelven al agente de la tarea afectada, con las reglas del paso 3.5. Cuando pase, marca la línea de cierre.
   - En planes sin bloques, usa cada fase de `tasks.md` como bloque (o grupos de 4 tareas) y añade la línea de cierre.
5. Salvo el paso de `haiku` a `sonnet`, si una tarea parece necesitar otro modelo u otro agente, no lo cambies: explícalo y pregunta. En planes sin **Revisión:** o **Leer:**, usa el modelo por defecto del revisor y pasa las rutas de spec, plan y ADR.
6. Puedes lanzar en paralelo tareas independientes. Antes de tener **más de dos agentes a la vez**, pregunta al usuario: gasta el cupo de la sesión mucho más deprisa.
7. Si una tarea requiere una acción de nivel superior al permitido en `.forge/forge.toml`, para y explícalo.
8. Al terminar todas las tareas, pide a **test-engineer** la verificación final del plan y propone `/retro <carpeta>`.

Informa al usuario de forma breve después de cada tarea: qué se hizo y pruebas; y el veredicto del revisor cuando lo haya.

Al cerrar cada bloque propón al usuario hacer `/clear`: el estado queda en `tasks.md` y se retoma con `/implementar`.
