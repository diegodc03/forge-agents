---
name: plan
description: Segundo paso del flujo SDD de Forge. A partir de una spec aprobada, consulta a los arquitectos especialistas y pide al arquitecto jefe el plan, las tareas, los ADR y la tabla de agentes y modelos.
argument-hint: "<NNN-nombre>"
---

# /plan: planificar una spec aprobada

Spec: $ARGUMENTS

1. Abre `specs/<carpeta>/spec.md`. Si su estado no es `aprobada`, dilo y para: hace falta `/aprobar spec <carpeta>`.
2. Lee el tipo de proyecto en `.forge/forge.toml` y elige especialistas:
   - desarrollo: **software-architect**
   - servidor: **infra-architect**
   - hardware: **hardware-architect** y **software-architect**
   - diseno: **software-architect** (y pide al **ui-designer** una nota de diseño)
   - documentacion: ninguno
   Usa solo los que estén en `.claude/agents/`.
3. Lanza los especialistas en paralelo con la spec. Cada uno devuelve una nota breve.
4. Ejecuta `forge model list --plano` para tener la lista de agentes, niveles y modelos actuales.
5. Delega en **chief-architect** pasándole: la spec, las notas de los especialistas y la salida del paso anterior. Debe escribir `plan.md`, `tasks.md` y los ADR con las plantillas de `.claude/skills/plan/`.
6. Muestra al usuario un resumen: enfoque elegido, ADR creados, número de tareas, modo de verificación que se aplicará (`verificacion` en `.forge/perfil-efectivo.md`), la **tabla de agentes y modelos** completa y, antes de que apruebe:
   - **Tiempo aproximado:** entre 2 y 5 minutos por tarea, más 5 a 20 de verificación final. En modo `bloques` o `tarea`, bastante más. Di que es orientativo y, si pasa de 2 horas, que puede agotar la sesión.
   - **Paradas:** cuántas veces tendrá que intervenir y por qué (puertas dentro del plan, acciones que requieren aprobación). Si no hay ninguna, dilo.
   - En modo `ninguna`, qué tareas de riesgo alto se ejecutarán sin revisión.
7. Di que puede pedir cambios antes de aprobar (por ejemplo, "la tarea 3 con opus" o "júntalas más"). Aplícalos en `plan.md` y `tasks.md`.
8. Recuerda que el plan está en borrador y que `/aprobar plan <carpeta>` lo aprueba y **arranca la implementación** (`sin arrancar` para solo aprobar).

No implementes nada en este paso.
