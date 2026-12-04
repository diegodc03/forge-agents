---
name: arranque
description: Decisiones de arranque de un proyecto de Forge (destino, estilo, datos, acceso, red). Se hace una vez por proyecto y queda en .forge/arranque.md; si ese archivo no existe, hay que hacerlo antes de empezar a trabajar. Úsala también cuando el usuario quiera revisar esas decisiones.
---

# /arranque: decisiones de arranque del proyecto

1. Lee `.forge/perfil-efectivo.md` y, si existe, `.forge/arranque.md`.
2. Muestra en una tabla los valores que se aplicarían (destino, estilo, datos, acceso, red, verificación) y de dónde salen (perfil, proyecto o kit). Si alguno sale de "kit" porque no hay perfil, dilo.
3. Pregunta en **una sola tanda** si en este proyecto quiere algo distinto. Si tienes una herramienta de preguntas con opciones, úsala, y ofrece como opciones los destinos y estilos que existan en el perfil. Para `verificacion` explica en una línea cada valor: `ninguna` (sin tester ni revisor), `final` (una vez al final, recomendado; el riesgo alto se revisa en el momento), `bloques` y `tarea` (más control y más gasto).
4. Aplica cada cambio con `forge pref set <clave> <valor>` (en la terminal, con la herramienta Bash) y vuelve a leer `.forge/perfil-efectivo.md`.
5. Si el usuario elige un destino que no está descrito en su perfil (por ejemplo `aws` o `proxmox`), pregúntale lo mínimo para describirlo y propón guardarlo con `/forge-perfil destino <nombre>`, para no tener que repetirlo en el siguiente proyecto.
6. Escribe `.forge/arranque.md`:

   ```
   # Arranque del proyecto
   **Confirmado:** AAAA-MM-DD
   | Tema | Valor | Origen |
   | --- | --- | --- |
   | destino | ... | perfil / proyecto |
   ...
   Notas: lo que haya dicho el usuario que no encaje en la tabla.
   ```

7. Resume en dos líneas qué se va a usar y sigue con lo que el usuario había pedido.

Si `.forge/arranque.md` se borra, este arranque se vuelve a hacer la próxima vez.
