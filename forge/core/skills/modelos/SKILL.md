---
name: modelos
description: Muestra qué modelo usa cada agente de Forge en este proyecto y cómo cambiarlo. Úsala cuando el usuario pregunte por modelos, niveles o quiera cambiar el modelo de un agente.
---

# /modelos: ver y cambiar modelos

1. Ejecuta `forge model list` y muestra el resultado.
2. Explica en dos líneas los niveles (`razonamiento`, `general`, `rapido`) y qué modelo corresponde a cada uno.
3. Recuerda las formas de cambiarlo:
   - Un agente en este proyecto: `forge model set <agente> <nivel|modelo>` (el usuario lo ejecuta en su terminal, o tú si te lo pide).
   - Un nivel en todos los proyectos: `forge model nivel <nivel> <modelo>`.
   - Una tarea concreta: cambiando su fila en la tabla del plan antes de aprobarlo.
   - La sesión principal: `forge run` usa Sonnet en un proyecto; `forge run --model <modelo>` o `/model` lo cambian.
4. Tras cambiar un agente, `forge sync` regenera `.claude/agents/`. Los cambios se ven en una sesión nueva.
