# Tareas NNN: título

Cada tarea: agente, modelo, riesgo, dependencias y criterio de hecho verificable. El orquestador las ejecuta en orden. Las de riesgo alto llevan segunda revisión con otro modelo. **Leer** dice qué necesita abrir el agente. Las de riesgo bajo se revisan juntas al cerrar su bloque.

Reglas comunes: ... (una sola vez; las tareas no las repiten)

## Bloque 1: nombre

- [ ] **T1. Título corto**
    - Agente: backend-dev
    - Modelo: haiku
    - Riesgo: bajo
    - Revisión: sonnet
    - Depende de: ninguna
    - Leer: `plan.md` § ..., `ruta/archivo`
    - Alcance: archivos y funciones que se tocan
    - Pruebas primero: `...` con los casos ...
    - Criterio de hecho: la prueba `...` pasa y ...
- [ ] **T2. ...**
    - Agente: ...
    - Modelo: ...
    - Riesgo: alto
    - Revisión: opus
    - Segunda revisión: sonnet
    - Depende de: T1
    - Leer: ...
    - Alcance: ...
    - Pruebas primero: ...
    - Criterio de hecho: ...
- [ ] **Cierre del bloque 1:** revisión de las tareas de riesgo bajo; `test-engineer` si hay tareas de riesgo medio o alto.
