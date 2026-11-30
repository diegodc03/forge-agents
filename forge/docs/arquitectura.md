# Arquitectura de Forge

## Principios

- **Un motor:** Claude Code con tu suscripción. Sin servicio propio por debajo y sin API.
- **Todo en archivos abiertos:** reglas, agentes, skills y specs en markdown dentro del repo.
- **Specs primero, con dos puertas humanas:** spec aprobada antes de planificar, plan aprobado antes de programar.
- **Roles estrechos:** cada subagente tiene un papel, contexto propio y herramientas acotadas.
- **La IA no ve los secretos:** los usa a través de MCP o comandos que los cargan por dentro.
- **Mejora con el uso:** retrospectivas y exámenes, con cambios que apruebas tú.

## Capas

1. **Kit (este repo):** fuente de verdad de agentes, skills, hooks, guías, plantillas y política de modelos.
2. **forge:** lanzador y gestor. Genera en cada proyecto `.claude/agents` (con el modelo resuelto), `.claude/skills`, `.claude/hooks`, `.claude/settings.json` y `.mcp.json`, y lanza Claude Code comprobando que usa la suscripción.
3. **Proyecto:** `.forge/forge.toml` (tipo, nivel máximo, agentes, modelos, MCP, secretos, reglas de niveles), `AGENTS.md`, `CLAUDE.md`, `specs/`, `docs/adr/`, `retro/`.
4. **Bóveda:** catálogo y valores cifrados, fuera de los proyectos.

Los archivos generados no se editan a mano: si se hace, `forge sync` guarda una copia `.editado-a-mano` antes de regenerar. Lo personal de un proyecto va en `.claude/settings.local.json`, en `.forge/agents/` (agentes propios o que sustituyen a los del kit) y en `.forge/forge.toml`.

## Agentes

| Agente | Nivel | Papel |
| --- | --- | --- |
| chief-architect | razonamiento | Plan, tareas, ADR, tabla de agentes y modelos |
| software-architect | razonamiento | Especialista en software (solo lee y aconseja) |
| infra-architect | razonamiento | Especialista en infraestructura |
| hardware-architect | razonamiento | Especialista en hardware y firmware |
| spec-writer | general | Escribe specs |
| backend-dev | general | Java, Spring Boot, datos |
| frontend-dev | general | Angular, PWA, interfaz |
| firmware-dev | general | ESP32, ESPHome, ESP-IDF |
| ui-designer | general | Pantallas, estados, sistema de diseño |
| test-engineer | general | Pruebas y evidencia |
| reviewer | razonamiento | Revisión con guías y evidencia |
| homelab-operator | general | Operación del servidor por niveles |

El orquestador es la sesión principal: delega en los especialistas, pasa sus notas al arquitecto jefe y ejecuta las tareas con el agente y el modelo de la tabla aprobada.
