# Forge Agents

Un kit para trabajar con **Claude Code** como si fuera un equipo de agentes siguiendo un flujo de especificaciones (SDD): un arquitecto jefe con especialistas, desarrolladores, revisor y tester. Funciona con tu suscripción de Claude, sin API, y protege tus credenciales para que la IA nunca las vea.

Este repositorio tiene tres piezas que se ven mejor juntas:

| Carpeta | Qué es | Para qué sirve |
| --- | --- | --- |
| [`forge/`](forge/) | **El kit**: comando `forge`, agentes, skills, hooks, plantillas por tipo de proyecto y documentación | Es el programa. Se instala una vez y se usa en todos tus proyectos |
| [`forge-perfil/`](forge-perfil/) | **Ejemplo de perfil personal**: entorno, preferencias, destinos y estilos visuales | Muestra lo que Forge sabe de *ti* y aplica por defecto en cada proyecto |
| [`forge-vault/`](forge-vault/) | **Ejemplo de bóveda de secretos**: catálogo de capacidades y clave pública | Muestra cómo se declaran las credenciales sin exponer nunca su valor |

## La idea en una frase

Forge separa **lo que hace el kit** (`forge/`), **quién eres tú** (`forge-perfil/`) y **qué credenciales tienes** (`forge-vault/`). El kit es igual para todo el mundo; el perfil y la bóveda son los tuyos.

```
forge (terminal) ──> Claude Code con tu suscripción
   │                   ├─ orquestador (sigue CLAUDE.md)
   │                   ├─ subagentes: arquitectos, devs, ui, tester, revisor, operador
   │                   ├─ skills: /spec /aprobar /plan /implementar /revisar /retro /examen /rapido
   │                   └─ hooks: protección de secretos, niveles de acción, registro
   ├─ perfil  (forge-perfil)  ──> tus preferencias por defecto
   └─ bóveda  (forge-vault)   ──> catálogo + valores cifrados con age
```

## Flujo de trabajo

1. `/spec <idea>`: se escribe qué y por qué, con supuestos y preguntas.
2. `/aprobar spec NNN`: la apruebas tú.
3. `/plan NNN`: los especialistas aconsejan y el arquitecto jefe escribe el plan y la tabla de **agente, modelo y riesgo** de cada tarea.
4. `/aprobar plan NNN`: revisas y apruebas; la implementación arranca sola.
5. `/implementar NNN`: cada tarea la hace su agente con su modelo y sus pruebas unitarias; el tester y el revisor pasan según el [modo de verificación](#modo-de-verificación) (por defecto, una vez al final).
6. `/retro NNN`: propuestas de mejora del kit; decides tú.

## Uso diario

No hace falta copiar las carpetas en cada proyecto: `~/.local/bin/forge` enlaza con este repo y `~/.config/forge/config.toml` apunta al perfil y a la bóveda.

```bash
forge new desarrollo mi-proyecto   # proyecto nuevo
cd ~/ruta/repo && forge adopt desarrollo   # o añadir Forge a un repo que ya existe (una sola vez)
forge run                          # cada vez que trabajes: sincroniza y abre Claude Code
```

Dentro de Claude Code, la primera vez `/arranque`; después, el [flujo de trabajo](#flujo-de-trabajo).

| Quiero | Cómo |
| --- | --- |
| Actualizar Forge | `git pull` en este repo; cada proyecto lo recibe en su siguiente `forge run` |
| Abrir la sesión con otro modelo | `forge run --model opus` (por defecto, Sonnet) |
| Ver o cambiar modelos de los agentes | `forge model list`, `forge model set <agente> <nivel\|modelo>` |
| Ver preferencias del proyecto | `forge pref list` |
| Gastar menos sesión | `/clear` después de `/spec` y al terminar una implementación |
| Aprobar un plan sin que arranque | `/aprobar plan 001 sin arrancar` |
| Retomar tras un corte | `/implementar 001` |
| Un cambio pequeño, de una sola tarea | `/rapido <qué quieres>` |
| Comprobar que todo está bien | `forge doctor` |

### Aprobar y dejarlo trabajando

`/plan` te enseña antes de aprobar las tareas, el tiempo aproximado (2 a 5 minutos por tarea más 5 a 20 de verificación final) y las paradas previstas. Al aprobar, trabaja hasta el final con dos agentes a la vez como máximo. Una tarea que falla dos veces queda bloqueada con su motivo y sigue con las que no dependan de ella.

Solo para si hace falta tu aprobación (cambios reales o difíciles de deshacer, `push`), si el plan tenía una puerta tuya, si Claude Code pide un permiso o si se agota la sesión. Para menos permisos, usa el modo automático (`Shift+Tab`).

Tamaño de los planes: pequeño (2 o 3 páginas) 3 a 6 tareas; mediano 7 a 10; grande hasta 15.

### Modo de verificación

Decide cuándo pasan `test-engineer` y `reviewer`.

| Modo | Cuándo pasan |
| --- | --- |
| `ninguna` | Solo si los pides; antes de aprobar te dice qué tareas de riesgo alto van sin revisión |
| `final` (por defecto) | Una vez al final; las tareas de riesgo alto se revisan en el momento |
| `bloques` | En tareas de riesgo medio y alto, y al cerrar cada bloque |
| `tarea` | Revisión en cada tarea |

- Un proyecto: `forge pref set verificacion bloques`.
- Todos: `verificacion` en `forge-perfil/preferencias.toml`.
- Una sola vez: `/implementar 001 bloques`.

### Qué no se actualiza solo

- `forge run` actualiza agentes, skills, hooks, guías, ajustes y MCP. **No reescribe `AGENTS.md` ni `CLAUDE.md`** de un proyecto ya creado.
- En un proyecto antiguo, cambia a mano en su `AGENTS.md` la línea de `/implementar` por: "`test-engineer` y `reviewer` pasan según `verificacion` (por defecto una vez al final; el riesgo alto se revisa en el momento)". Compara el resto con `forge/core/AGENTS.md` y `forge/core/CLAUDE.md`.
- Tras actualizar Forge, ejecuta `forge sync` en cada proyecto (o `forge run`) para recibir los agentes con `tools:` y `.forge/arbol.md`. En un proyecto antiguo, copia a mano a su `AGENTS.md` y `CLAUDE.md` las líneas nuevas sobre el árbol, la agrupación de tareas y `Agente: orquestador`.
- Las skills de diseño y animación viven en `~/.claude/skills`, fuera de este repo: en otro ordenador hay que instalarlas.
- La clave age y los secretos no viajan con `git`.

## Playwright y ahorro de tokens

### Cómo se usa Playwright

Playwright es un servidor MCP que Forge configura (`forge/core/mcp.toml`: `npx @playwright/mcp@latest`, sin secretos). No hay código propio de Playwright en Forge.

- **Dónde está:** las plantillas `desarrollo` y `diseno` lo listan en `[mcp] servidores`. `forge sync` lo escribe en `.mcp.json`, y `frontend-dev` y `test-engineer` lo usan porque su `tools:` incluye `mcp__playwright__*` (los demás agentes no lo ven). `forge doctor` comprueba que exista `npx`. `servidor`, `hardware` y `documentacion` no lo llevan.
- **Quién lo usa:** `frontend-dev` y `test-engineer` pueden usarlo; `frontend-dev` abre la pantalla y comprueba que se ve como se espera. La plantilla de diseño exige revisar con Playwright toda pantalla programada, contra `design/DESIGN.md`, los tokens y los estados de la spec (vacío, carga, error, éxito y texto largo).
- **Pruebas E2E:** si el proyecto tiene interfaz web, `test-engineer` escribe tests `@playwright/test` en `e2e/` (uno por flujo crítico de la spec), con `npm run e2e` como criterio de hecho. Se ejecutan por comando, sin gastar tokens al repetirlos. La comprobación visual con el MCP queda para explorar y para `frontend-dev`.
- **Límite:** `@latest` no fija la versión del MCP.

### Cómo se gastan pocos tokens

- **Modelo mínimo suficiente:** tres niveles (opus, sonnet, haiku) y se usa el más bajo que resuelva la tarea; haiku solo para lo mecánico, y si falla se repite con sonnet. El orquestador va en Sonnet.
- **Menos agentes:** planes agrupados en bloques, revisión según el riesgo, `verificacion = final` por defecto y dos agentes en paralelo como máximo.
- **Contexto acotado:** cada agente recibe solo el texto de su tarea y un campo **Leer:** con lo que necesita, y localiza con Grep el tramo exacto. `docs/MAPA.md` (60 líneas como máximo) evita explorar a ciegas.
- **Skills a demanda:** el orquestador lee solo 1 o 2 skills de diseño por tarea, nunca la tabla entera.
- **Context7 por CLI** en vez de MCP, para no cargar otro servidor en cada sesión.
- **Sin interrupciones** tras aprobar el plan, plan proporcional al proyecto y `/rapido` para cambios pequeños sin spec ni plan.
- **Memoria de agentes** limitada a errores repetidos y convenciones, en pocas líneas.
- **Lanzar un agente cuesta de arranque**, aunque no haga nada, sobre todo por las herramientas que hereda. Medidas:
  - Todos los agentes llevan `tools:` con lo justo (antes cinco heredaban todas las herramientas de todos los MCP). Los MCP de servicios van por patrón (`mcp__esp-idf__*`, `mcp__home-assistant__*`).
  - `/implementar` agrupa en **una sola delegación** las tareas seguidas del mismo agente y modelo (riesgo bajo o medio; las de riesgo alto van solas) y continúa con `SendMessage` en vez de lanzar otro agente.
  - Las tareas mecánicas de un archivo llevan `Agente: orquestador`: las hace la sesión principal sin lanzar nada.
  - Playwright solo lo ven los agentes que lo necesitan (`mcp__playwright__*` en su `tools:`).
- **Árbol de archivos (`forge arbol`):** genera `.forge/arbol.md` con cada carpeta, sus archivos, líneas y símbolos (clases y funciones). Se regenera con `forge sync`, `forge run` y tras cada commit de `/implementar`; no se versiona. Agentes y orquestador lo leen antes de Grep o Glob, y para una funcionalidad nueva buscan en él la carpeta con archivos parecidos.

### Mejoras pendientes (no aplicadas)

1. Fijar la versión de `@playwright/mcp` y usar `--headless`.
2. Indicar a `frontend-dev` y a la plantilla de diseño: snapshot de accesibilidad primero (texto, barato) y captura solo si hace falta.

## Novedades

### 2026-12-13
- **Menos coste por agente:** `tools:` en todos los agentes, Playwright solo visible para `frontend-dev` y `test-engineer`, tareas agrupadas por agente, `SendMessage` en vez de relanzar y tareas mecánicas hechas por el orquestador.
- **`forge arbol`:** árbol de archivos con líneas y símbolos en `.forge/arbol.md`, para buscar con pocos tokens.
- **Tests E2E:** `test-engineer` escribe pruebas `@playwright/test` por flujo crítico en proyectos con interfaz web (nueva guía PR11).

### 2026-12-07
- **`/rapido`:** cambios de una sola tarea sin spec ni plan. Antes de tocar nada dice si cabe; si no, enumera las tareas y propone `/spec`.

### 2026-12-05
- **Modo de verificación** (`ninguna`, `final`, `bloques`, `tarea`); por defecto `final`. Se pregunta en `/arranque`.
- **Sin interrupciones:** aprobar el plan arranca la implementación, con estimación de tiempo y paradas por adelantado.
- **Planes proporcionados:** 3 a 6 tareas en trabajos pequeños, 15 como máximo; sin tareas sueltas de auditoría o verificación.
- **Menos agentes:** tareas en bloques y dos agentes a la vez como máximo.
- **Orquestador en Sonnet** al usar `forge run` en un proyecto (`orquestador` en `forge/core/models.toml`).
- **Lecturas cortas:** fichas y extractos en vez de documentos grandes; reglas comunes una sola vez en `tasks.md`.
- **Commits sin firma de IA** en proyectos Forge (`attribution` vacío en los ajustes).
- **Modelo según riesgo:** desarrollo de riesgo bajo en Haiku (sube a Sonnet al primer fallo), medio en Sonnet, revisión de riesgo alto en Opus con segunda revisión.
- **Memoria:** `docs/MAPA.md` por proyecto, campo **Leer:** en cada tarea y memoria propia en `reviewer`, `backend-dev` y `frontend-dev`.
- **Skills de diseño y movimiento** anotadas en la plantilla de `CLAUDE.md`, leyendo solo las que pida la tarea.

## Cómo se usan las tres carpetas

### `forge/`: el kit
Contiene el comando `forge` (`bin/forge`), los agentes (`core/agents/`), los skills del flujo (`core/skills/`), los hooks de seguridad (`core/hooks/`) y las plantillas por tipo de proyecto (`templates/`: desarrollo, servidor, hardware, diseño, documentación).
Instalación: [`forge/INSTALL.md`](forge/INSTALL.md). Detalle de comandos y estructura: [`forge/README.md`](forge/README.md). Diseño: [`forge/docs/`](forge/docs/).

### `forge-perfil/`: tu perfil
Es lo que Forge usa **cuando un proyecto no dice otra cosa**:

- `entorno.md`: qué tienes montado (equipos, servidor, red).
- `preferencias.toml`: destino, estilo, datos, acceso, red, idioma, licencia, y qué decide solo el arquitecto frente a lo que siempre pregunta.
- `destinos/`: cómo se ejecuta o despliega en cada sitio (local, Proxmox...).
- `estilos/` y `paletas/`: estilos visuales con `DESIGN.md` y tokens CSS/JSON.

Se crea con `forge perfil init` y se edita con el skill `/forge-perfil`. Un proyecto puede sobrescribir cualquier valor en `.forge/forge.toml`.

### `forge-vault/`: la bóveda
- `catalogo.toml`: declara **qué** credenciales existen (servicio, permisos mínimos, nivel máximo de acción, variable de entorno, caducidad, cómo probarla y cómo crearla). **Nunca contiene valores.**
- `secretos/`: aquí irían los valores cifrados con [age](https://github.com/FiloSottile/age) (`<id>.age`). Está **vacía a propósito** y excluida de git.
- `destinatarios.txt`: clave pública age. Es pública por diseño; la clave privada nunca se sube.

Gestión: `forge secrets init|list|add|check|rm|rekey`. Los hooks impiden que el agente lea el valor: la IA solo ve el catálogo y recibe el secreto como variable de entorno en el momento de usarlo.

## Qué NO está en este repositorio
- Valores de secretos ni claves privadas.
- Los UI Kits de terceros usados como referencia visual (tienen su propia licencia). Los estilos incluyen sus tokens y `DESIGN.md`, pero no esas imágenes.

## Primeros pasos
```bash
git clone https://github.com/diegodc03/forge-agents.git
cd forge-agents/forge
./install.sh          # ver INSTALL.md
forge init
forge perfil init     # crea tu perfil a partir de forge/perfil-plantilla
forge secrets init    # crea tu bóveda
forge new desarrollo mi-proyecto
```

> Los textos y comandos están en español. Para tu propio perfil y bóveda parte de `forge/perfil-plantilla/` y `forge/vault/catalogo.example.toml`, no de las carpetas de ejemplo.
