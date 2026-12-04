# Modelos en Forge

Los agentes no nombran modelos, tienen un **nivel**. `core/models.toml` traduce cada nivel al modelo de cada herramienta. Así se cambia de modelo en un sitio y, si algún día usas otra aplicación de terminal, solo se añade su traducción.

| Nivel | Para qué | Claude (por defecto) |
| --- | --- | --- |
| razonamiento | Arquitectura, seguridad, protocolos, revisión exigente | opus |
| general | Implementación con plan claro, pruebas | sonnet |
| rapido | Tareas mecánicas | haiku |

## Quién elige y dónde

Del más concreto al más general:

1. **Una tarea:** el arquitecto jefe propone agente, modelo, riesgo y segunda revisión en la tabla de `plan.md` y `tasks.md`. Tú cambias filas antes de `/aprobar plan`. Al implementar, el orquestador pasa ese modelo en cada invocación del subagente, que es lo que Claude Code aplica primero.
2. **Un agente en un proyecto:** `forge model set reviewer opus` (escribe `[modelos]` en `.forge/forge.toml` y regenera).
3. **Un nivel en todos tus proyectos:** `forge model nivel general opus` (escribe `~/.config/forge/models.toml`).
4. **La sesión principal:** en un proyecto, `forge run` usa Sonnet (`orquestador` en `models.toml`). Se cambia con `forge run --model opus` o `/model` dentro de Claude Code.

Valores que acepta Claude Code en un subagente: `sonnet`, `opus`, `haiku`, `fable`, `inherit` o un ID completo como `claude-opus-5-5`. Qué modelos tienes disponibles depende de tu plan.

## Cupo de la suscripción

Más subagentes y más modelos de nivel alto gastan el cupo antes. El criterio del arquitecto es el nivel más bajo que resuelva bien la tarea. `npx ccusage@latest` y `/usage` muestran el consumo.

## Otras herramientas de terminal

Las reglas (`AGENTS.md`), las specs, las guías y las plantillas son markdown y cualquier agente puede leerlas. Para otra herramienta hace falta:

1. Sus nombres de modelo en `[herramientas.<nombre>]` de `core/models.toml`.
2. Un adaptador en `forge sync --herramienta <nombre>` que escriba sus agentes en su formato. Hoy solo existe el de Claude Code.
