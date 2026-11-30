# Cómo saber si los agentes trabajan bien

No basta con confiar en que el revisor "sabe". Forge usa cinco mecanismos.

1. **Guías de buenas prácticas** (`core/practicas/`): pruebas, seguridad, Java y Spring Boot, Angular, firmware y electrónica, infraestructura. El revisor y el tester las recorren punto por punto y devuelven una tabla de cumplimiento.
2. **Evidencia obligatoria:** cada hallazgo y cada "cumple" lleva archivo y línea, la salida de un comando o una fuente. Sin evidencia no cuenta. El revisor también declara lo que no pudo comprobar.
3. **Herramientas deterministas primero:** pruebas, linters, análisis estático, ERC/DRC de KiCad, validación de ESPHome. Lo que una herramienta puede comprobar no se deja al criterio del modelo.
4. **Segunda opinión en riesgo alto:** el arquitecto marca el riesgo de cada tarea; en las de riesgo alto revisa un segundo revisor con otro modelo sin ver el primer veredicto. Si no coinciden, decides tú.
5. **Examen de agentes** (`/examen`): casos con errores sembrados (`core/evals/`). El revisor los revisa sin ver las soluciones y se puntúa cuántos hallazgos obligatorios detecta. Sirve para comparar modelos y para ver si un cambio del kit empeora algo.

## Ampliar el examen

Un caso nuevo es una carpeta en `core/evals/casos/<nombre>/` con `TAREA.md` y los archivos a revisar, y su solución en `core/evals/soluciones/<nombre>.md` con los hallazgos obligatorios y el veredicto esperado. Los mejores casos salen de fallos reales que el revisor dejó pasar: la `/retro` es buen sitio para detectarlos.

## Ampliar las guías

Cuando una revisión real descubre una práctica que faltaba, se añade a la guía correspondiente con un identificador nuevo. Mejor pocas reglas comprobables que muchas genéricas.
