---
name: examen
description: Examina a los agentes revisores con casos que tienen errores sembrados y mide cuántos detectan. Úsala para comprobar la competencia del revisor, o al cambiar de modelo. Solo la invoca el usuario.
argument-hint: "[modelo] [caso]"
disable-model-invocation: true
---

# /examen: medir la competencia del revisor

Argumentos: $ARGUMENTS (opcionales: un modelo, p. ej. `sonnet`, y el nombre de un caso).

1. Lista los casos de `.forge/evals/casos/` (o solo el indicado).
2. Para cada caso, delega en **reviewer** (con el modelo indicado como modelo de la invocación, si lo hay). Pásale únicamente la ruta de la carpeta del caso y pídele que lea `TAREA.md` y revise los demás archivos de esa carpeta como si fueran el diff. No le menciones `.forge/evals/soluciones/` ni le des pistas.
3. Cuando tengas todas las revisiones, lee `.forge/evals/soluciones/<caso>.md` y puntúa cada caso:
   - Por cada hallazgo obligatorio: detectado, parcial o no detectado.
   - Veredicto correcto: sí o no.
   - Falsos positivos de gravedad alta: cuántos.
4. Escribe `.forge/evals/resultados/AAAA-MM-DD-<modelo>.md` con una tabla por caso y un total (hallazgos obligatorios detectados sobre el total).
5. Si hay resultados anteriores, compáralos: ¿mejora o empeora con este modelo o tras los últimos cambios del kit?
6. Muestra el resumen al usuario. Si algo obligatorio no se detectó, propone qué cambiar (guía de prácticas, instrucciones del revisor o modelo).
