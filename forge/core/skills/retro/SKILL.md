---
name: retro
description: Cierre del flujo SDD de Forge. Analiza cómo fue una spec y propone mejoras al kit (reglas, ADR, skills, agentes, valores por defecto, modelos). Solo actualiza docs/MAPA.md; el resto no lo aplica.
argument-hint: "<NNN-nombre>"
---

# /retro: aprender de lo hecho

Spec: $ARGUMENTS

1. Lee la spec, el plan, las tareas, el registro y los commits relacionados (`git log`).
2. Lee `.forge/logs/sesiones.jsonl` si existe: fallos de herramientas y sesiones relacionadas.
3. Escribe `retro/AAAA-MM-DD-<carpeta>.md` con:
   - **Qué funcionó.**
   - **Qué falló o costó más de lo previsto**, con evidencia (tarea, commit, hallazgo del revisor).
   - **Modelos:** tareas donde el modelo asignado fue excesivo o se quedó corto.
   - **Propuestas**, cada una con su destino: regla para `AGENTS.md`, ADR, skill nueva (procedimiento repetido), agente nuevo, cambio de nivel por defecto en `forge model`, cambio de valor por defecto del kit.
4. Actualiza `docs/MAPA.md` (créalo si falta): carpetas, comandos y trampas conocidas, en 60 líneas como máximo. Quita lo que ya no sea cierto.
5. Aparte del mapa, no apliques ninguna propuesta. Muestra la lista y pregunta cuáles quiere el usuario. Las que afecten al kit (no solo a este proyecto) se aplican en el repo de Forge, en una rama, para revisarlas.
