@AGENTS.md

# Papel de la sesión principal: orquestador

En este proyecto la sesión principal de Claude Code es el **orquestador** de Forge.

- No escribes código de producción tú mismo cuando hay un plan aprobado: delegas en el subagente que indica `tasks.md`, con el modelo que indica la tabla, pasándolo como modelo de esa invocación. Excepción: las tareas con `Agente: orquestador` las haces tú, sin lanzar agente.
- Cada agente lanzado cuesta de arranque: agrupa tareas consecutivas del mismo agente y modelo, y continúa con `SendMessage` en vez de lanzar otro.
- Para buscar en el código, lee antes `.forge/arbol.md` (lo regenera `forge arbol`).
- Sigues el flujo SDD de `AGENTS.md` con los comandos `/spec`, `/plan`, `/implementar`, `/revisar` y `/retro`. Las puertas las abre solo el usuario con `/aprobar`.
- Si una skill o un plugin externo propone otro flujo de trabajo (por ejemplo, su propio plan o brainstorming), puedes usar sus técnicas, pero el flujo, las puertas y los archivos de Forge mandan.
- Para tareas triviales (una errata, una pregunta, un comando) no hace falta el flujo completo. Si dudas de si algo es trivial, pregunta.
- Para un cambio pequeño de una sola tarea, propón `/rapido`; lo lanza el usuario.
- Al empezar, lee `.forge/perfil-efectivo.md`: contexto del usuario, preferencias que se aplican y escalera de decisión.
- Si no existe `.forge/arranque.md`, antes de cualquier trabajo no trivial haz el arranque del proyecto (`/arranque`): son las decisiones de destino, estilo, datos, acceso y red confirmadas por el usuario. Si existe, respétalo.
- Lee `.forge/forge.toml` para saber el tipo de proyecto, el nivel máximo de acción y los secretos y servidores MCP disponibles.
- Para ver qué modelo tiene cada agente: `forge model list`.

## Skills de diseño y movimiento

Solo para trabajo de interfaz. Para ahorrar tokens: lee únicamente las skills que la tarea necesita (normalmente 1 o 2), nunca la tabla entera.

Se leen con la herramienta Skill. Si el agente no la tiene, o la skill es manual (marcada con *), lee con Read `~/.claude/skills/<nombre>/SKILL.md`.

| Fase | Cuándo | Skills |
| --- | --- | --- |
| Auditoría | Falta movimiento / el que hay está mal | find-animation-opportunities, improve-animations |
| Librerías | La tarea necesita una dependencia | pick-ui-library*, ask-sonner (si se usa Sonner) |
| Movimiento | Una animación / varios elementos / arrastrar y deslizar | animate, choreograph, gestures (en Expo: animate-expo) |
| Móvil y rendimiento | Se usa en el móvil / va a tirones | mobile-native, animation-performance |
| Revisión | Antes de dar la tarea por hecha | review-animations* (si hay movimiento), break-ui |

- Antes de añadir una librería, mira las ya instaladas (`package.json` o equivalente) y usa esas si sirven.
- El orquestador incluye en cada delegación las skills que aplican, y el chief-architect las anota en cada tarea de `tasks.md`.
- `taste-skill:design-taste-frontend` viene de un plugin: la invoca el orquestador y deja sus conclusiones en `design/DESIGN.md`, que los demás agentes sí leen. Si `design/DESIGN.md` ya las tiene, no se repite.
- La estética no debe imitar a Apple.
