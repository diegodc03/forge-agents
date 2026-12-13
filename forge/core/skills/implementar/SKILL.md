---
name: implementar
description: Tercer paso del flujo SDD de Forge. Ejecuta las tareas de un plan aprobado delegando cada una en el agente y el modelo de la tabla, con pruebas y revisión según el modo de verificación (ninguna, final, bloques o tarea).
argument-hint: "<NNN-nombre> [T<n>] [ninguna|final|bloques|tarea]"
---

# /implementar: ejecutar un plan aprobado

**Sin interrupciones:** una vez en marcha, trabaja hasta el final sin pedir confirmaciones ni proponer pausas. Solo paras para: una acción que requiera aprobación o supere el nivel permitido, algo de "Preguntar siempre antes de" (`.forge/perfil-efectivo.md`), una puerta del usuario que ya figure en el plan aprobado, o el límite de la sesión.

Argumentos: $ARGUMENTS

1. Abre `specs/<carpeta>/plan.md`. Si su estado no es `aprobada`, dilo y para.
2. Lee `tasks.md`. Si se indicó una tarea (`T3`), ejecuta solo esa; si no, la primera pendiente cuyas dependencias estén hechas, y sigue en orden.
3. Decide el **modo de verificación**: lo que pida el usuario ahora (argumento o con sus palabras); si no dice nada, `verificacion` en `.forge/perfil-efectivo.md`; si falta o no es válido, `final`. Dilo en una línea antes de empezar.

| Modo | Durante la construcción | `test-engineer` y `reviewer` |
| --- | --- | --- |
| `ninguna` | Solo el criterio de hecho | Solo si el usuario los pide |
| `final` | Solo el criterio de hecho; las tareas de riesgo alto se revisan en el momento | Una vez al final |
| `bloques` | Revisión de cada tarea de riesgo medio o alto; `test-engineer` en las de riesgo alto | Además, al cerrar cada bloque |
| `tarea` | Revisión de cada tarea; `test-engineer` en las de riesgo medio o alto | Además, verificación final de pruebas |

**Cada agente lanzado cuesta de arranque**, aunque no haga nada. Por eso, en el paso 4:
   - **Tareas del orquestador:** si una tarea dice `Agente: orquestador`, hazla tú, ejecuta su criterio de hecho y haz su commit; no lances agente.
   - **Agrupa:** las tareas consecutivas del mismo agente y el mismo modelo, de riesgo bajo o medio y sin dependencia de otro agente entre ellas, van en **una sola delegación** (pega el texto de cada una). Las de riesgo alto van solas. En modo `tarea` no se agrupa. El agente las hace en orden, con un commit `T<n>: <título>` por cada una; tú ejecutas después el criterio de hecho de cada una y las marcas.
   - **Continúa, no relances:** si hay que devolver hallazgos o seguir con el mismo agente, usa `SendMessage` con su id. Un agente nuevo solo si cambia el modelo (por ejemplo, de `haiku` a `sonnet`).
   - **Árbol:** tras cada commit, ejecuta `forge arbol` (sin salida útil: solo mantiene `.forge/arbol.md` al día).
4. Para cada tarea o grupo:
   1. Delega en el **agente** de la tarea, pasando como modelo de la invocación el **modelo** indicado en la tarea. Pégale el texto de esa tarea y las reglas comunes (no el `tasks.md` entero) y dile que lea `.forge/arbol.md` y `docs/MAPA.md` si existen y lo que indica **Leer:**; si cita una sección, que la localice con Grep y lea solo ese tramo. El resto solo si le hace falta. Los desarrolladores escriben sus pruebas unitarias.
   2. Ejecuta tú el comando del criterio de hecho.
   3. Pasa **test-engineer** y **reviewer** solo cuando lo diga el modo. La revisión usa el modelo de **Revisión:**.
   4. Si la tarea es de **riesgo alto** y se revisa (modos `final`, `bloques` y `tarea`), delega otra vez en **reviewer** como segunda opinión, con el modelo de "Segunda revisión" y sin pasarle el primer veredicto. Si los dos veredictos no coinciden, manda el más estricto.
   5. Si falla el criterio de hecho, o el revisor dice `NO PASA`, o fallan las pruebas, devuelve los hallazgos al agente de la tarea con `SendMessage`. Si su modelo era `haiku`, desde el primer fallo repítela con `sonnet`, anótalo en la tarea y avisa al usuario. Como máximo dos vueltas; después, bloquéala (paso 5) y sigue.
   6. Si todo lo que toca en este modo pasa, marca la tarea como `- [x]` con la fecha y haz su commit `T<n>: <título>` si no lo hizo ya el agente (sin push y sin líneas `Co-Authored-By`; pide lo mismo a los agentes).
   - **Cierre de bloque, solo en modo `bloques`**, cuando todas sus tareas están hechas y antes de una puerta del usuario: **test-engineer** una vez si hay tareas de riesgo medio o alto, y **reviewer** una vez con el diff de sus commits si hay tareas de riesgo bajo, con el modelo de **Revisión:** más alto entre ellas. Marca la línea de cierre. En planes sin bloques, usa cada fase como bloque (o grupos de 4 tareas). En los demás modos, las líneas de cierre se marcan sin lanzar agentes.
5. **Tarea bloqueada:** márcala `- [!]` en `tasks.md` con el motivo en una línea y anótalo en `registro.md`. Si dejó cambios sin confirmar, apártalos solo en sus archivos (`git stash push -u -m "T<n> bloqueada" -- <archivos de la tarea>`). Sigue con las tareas que no dependan de ella, ni directa ni indirectamente. También se bloquea la que parezca necesitar otro modelo u otro agente: salvo el paso de `haiku` a `sonnet`, no los cambies. En planes sin **Revisión:** o **Leer:**, usa el modelo por defecto del revisor y pasa las rutas de spec, plan y ADR.
6. Puedes lanzar en paralelo tareas independientes, con **dos agentes a la vez como máximo**.
7. Si una tarea requiere una acción de nivel superior al permitido en `.forge/forge.toml`, para y explícalo.
8. Al terminar todas las tareas del plan, según el modo:
   - `final`: **test-engineer** una vez contra los criterios de la spec y después **reviewer** una vez con el diff de todos los commits de la spec, con el modelo de **Revisión:** más alto del plan y las skills de revisión de las tareas. Si el plan pasa de unas 15 tareas o el diff es muy grande, un revisor por fase. Los fallos vuelven al agente de la tarea afectada (paso 4.5) y se repite solo la comprobación que falló.
   - `bloques`: cierra el último bloque y pide a **test-engineer** la verificación final.
   - `tarea`: pide a **test-engineer** la verificación final.
   - `ninguna`: di claramente que nada ha pasado por `test-engineer` ni `reviewer` y ofrece `/revisar <carpeta>`.
   Marca la línea de verificación final solo si no queda nada bloqueado.
9. Cierra con un resumen: tareas hechas, bloqueadas (con motivo y cómo retomarlas), veredictos y lo que no se comprobó. Propón `/retro <carpeta>` y `/clear`.

Informa al usuario de forma breve después de cada tarea: qué se hizo y el resultado del criterio de hecho; y los veredictos cuando los haya.

Si la sesión se corta, el estado queda en `tasks.md` y se retoma con `/implementar`.
