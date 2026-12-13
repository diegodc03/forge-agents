# Forge

Kit para trabajar con Claude Code (con tu suscripción, sin API) como un equipo de agentes que sigue un flujo de especificaciones (SDD): un arquitecto jefe con especialistas, desarrolladores, revisor y tester, con modelos elegibles por agente y por tarea, una bóveda para tus credenciales y protecciones para que la IA nunca vea los secretos.

Sirve para cualquier tipo de proyecto: desarrollo, servidor, hardware, diseño o documentación.

## Cómo encaja

```
forge (terminal) ──> Claude Code con tu suscripción
   │                   ├─ orquestador (sesión principal, sigue CLAUDE.md)
   │                   ├─ subagentes: arquitectos, devs, ui, tester, revisor, operador
   │                   ├─ skills: /spec /aprobar /plan /implementar /revisar /retro /examen /modelos /rapido
   │                   └─ hooks: protección de secretos, niveles de acción, registro
   ├─ bóveda (age): catálogo de lo que tienes + valores cifrados
   └─ .mcp.json: Playwright, Context7, Figma, Home Assistant, ESP-IDF, FreeCAD...
```

## Flujo de trabajo

1. `/spec <idea>`: el spec-writer escribe qué y por qué, con supuestos y preguntas.
2. `/aprobar spec NNN`: la abres tú.
3. `/plan NNN`: los especialistas aconsejan y el arquitecto jefe escribe el plan, las tareas, los ADR y la tabla de **agente, modelo y riesgo** de cada tarea.
4. `/aprobar plan NNN`: revisas tareas, modelos, tiempo y paradas; al aprobar arranca la implementación sola.
5. `/implementar NNN`: cada tarea la hace su agente con su modelo y sus pruebas unitarias. `test-engineer` y `reviewer` pasan según la preferencia `verificacion`: `ninguna`, `final` (por defecto), `bloques` o `tarea`. En `final`, las tareas de riesgo alto se revisan en el momento, con una segunda revisión de otro modelo. Se cambia con `forge pref set verificacion <modo>` o, una vez, `/implementar NNN <modo>`.
6. `/retro NNN`: propuestas de mejora del kit, que decides tú.

## Comandos de terminal

| Comando | Qué hace |
| --- | --- |
| `forge init` | Crea tu configuración (`~/.config/forge/config.toml`) |
| `forge new <tipo> <nombre>` | Proyecto nuevo con su plantilla |
| `forge adopt <tipo>` | Añade Forge a un repo que ya existe |
| `forge run [--model M]` | Lanza Claude Code con el entorno del proyecto (en un proyecto, sesión principal en Sonnet salvo `--model`); se niega si hay clave de API |
| `forge sync` | Regenera `.claude/` y `.mcp.json` desde el kit |
| `forge arbol` | Regenera `.forge/arbol.md`: carpetas, archivos, líneas y símbolos, para buscar barato (también lo hace `forge sync`) |
| `forge model list` | Qué modelo usa cada agente |
| `forge model set <agente> <nivel\|modelo>` | Cambia un agente en este proyecto |
| `forge model nivel <nivel> <modelo>` | Cambia un nivel en todos tus proyectos |
| `forge agent new <nombre>` | Crea un agente propio del proyecto |
| `forge secrets init\|list\|add\|check\|rm\|rekey` | Gestiona la bóveda |
| `forge perfil init\|show\|ruta` | Tu perfil: entorno, preferencias, destinos y estilos |
| `forge pref list\|set\|reset` | Cambia preferencias del perfil solo en este proyecto |
| `forge doctor` | Comprueba programas, suscripción, bóveda, perfil y proyecto |
| `forge tipos` | Lista los tipos de proyecto |

## Estructura del kit

| Ruta | Contenido |
| --- | --- |
| `core/AGENTS.md`, `core/CLAUDE.md` | Reglas neutrales y papel del orquestador |
| `core/agents/` | Los 12 agentes, con nivel y no con modelo |
| `core/models.toml` | Traducción de nivel a modelo por herramienta |
| `core/skills/` | Comandos del flujo SDD con sus plantillas |
| `core/practicas/` | Guías de buenas prácticas que usan revisor y tester |
| `core/evals/` | Casos con errores sembrados para `/examen` |
| `core/hooks/` | Protección de secretos, niveles de acción y registro |
| `core/mcp.toml` | Servidores MCP que Forge sabe configurar |
| `core/defaults/` | Diseño por defecto (provisional) |
| `templates/<tipo>/` | Manifiesto y reglas de cada tipo de proyecto |
| `vault/` | Catálogo de ejemplo para la bóveda |
| `perfil-plantilla/` | Plantilla de tu perfil (`forge perfil init`) |
| `core/user-skills/` | `/forge-perfil` y `/forge-estilo`, disponibles en todos tus proyectos |
| `docs/` | Arquitectura, modelos, bóveda y competencia |
| `tests/test_forge.sh` | Pruebas de extremo a extremo |

Instalación paso a paso: [INSTALL.md](INSTALL.md).
