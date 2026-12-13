---
name: rapido
description: Vía corta de Forge para un cambio de una sola tarea, sin spec ni plan. Un desarrollador, comprobación y commit. Solo la invoca el usuario.
argument-hint: "<qué quieres cambiar>"
disable-model-invocation: true
---

# /rapido: un cambio de una sola tarea

Petición del usuario: $ARGUMENTS

1. Si no existe `.forge/arranque.md`, haz primero el arranque siguiendo `.claude/skills/arranque/SKILL.md`. Lee `.forge/perfil-efectivo.md` y `docs/MAPA.md` si existe.
2. Mira solo el código necesario para medir el cambio. **No escribas nada todavía.**
3. **Cuenta las tareas.** Una tarea es un resultado que el usuario puede ver o probar, hecho por un solo agente: una pantalla entera con sus estilos y su movimiento es una; no se cuenta por archivos ni componentes. Cabe en `/rapido` solo si se cumple todo:
   - un solo resultado que probar;
   - un solo desarrollador (si pide pantalla **y** servidor nuevos, son dos);
   - no hay que decidir nada caro de cambiar: modelo de datos, migración, stack, protocolo, acceso, red o servicios de pago;
   - lo que hay que hacer está claro con la petición y, como mucho, dos preguntas.

   Si no cabe, di cuántas tareas calculas, enuméralas en una línea cada una, explica qué condición falla, propón `/spec <petición>` y para.
4. Muestra y espera el OK:
   - **Tamaño:** 1 tarea.
   - **Cambio:** qué se va a hacer, en 3 líneas como máximo, con supuestos si los hay.
   - **Se comprueba con:** un comando o una prueba que detecte el fallo de verdad.
   - **Agente y modelo:** según `forge model list --plano`. `haiku` solo si es mecánico.
5. Con el OK, delega en ese **agente** con el modelo indicado: la petición, el criterio de hecho, qué leer y las skills de diseño que apliquen (1 o 2). Escribe sus pruebas unitarias.
6. Ejecuta tú la comprobación. Si falla, devuelve el fallo al agente; si era `haiku`, repite con `sonnet` y avisa. Como máximo dos vueltas; después para y explica qué falla.
7. Pasa **reviewer** si toca seguridad, datos que se pueden perder o concurrencia, si el usuario lo pide, o si `verificacion` es `bloques` o `tarea`. Con `ninguna`, solo si lo pide.
8. Haz un commit solo con los archivos del cambio (sin push y sin líneas `Co-Authored-By`).
9. Resume: qué se hizo, resultado de la comprobación, si hubo revisión y el commit.

Si a mitad resulta que no era una sola tarea, para, di lo que has visto y propón `/spec`. No sigas ampliando el cambio.

Los niveles de acción y lo de "Preguntar siempre antes de" valen igual que en el flujo completo.
