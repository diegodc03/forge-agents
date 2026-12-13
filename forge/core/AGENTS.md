# Reglas del proyecto (Forge)

Este archivo es la fuente neutral de reglas. Lo lee Claude Code a través de `CLAUDE.md`, y cualquier otro agente de terminal que entienda `AGENTS.md`.

## Idioma y tono

- Documentación, specs, planes, comentarios y mensajes en español, salvo que el proyecto diga otra cosa.
- Frases cortas y concretas. Números con unidades, nombres y fechas en vez de adjetivos.

## Principios de trabajo

1. **Pensar antes de programar.** Si algo es ambiguo, se pregunta o se anota como supuesto. Nunca se elige en silencio entre dos interpretaciones.
2. **Lo mínimo que resuelve el problema.** Sin funciones no pedidas, sin abstracciones de un solo uso, sin configuración "por si acaso".
3. **Cambios quirúrgicos.** Se toca solo lo que pide la tarea. El código ajeno que parezca mejorable se menciona, no se reescribe.
4. **Objetivos verificables.** Cada tarea tiene un criterio de hecho que se puede comprobar (un test, un comando, una captura).

## Flujo SDD

Todo trabajo no trivial sigue este orden. Cada paso deja un archivo en `specs/<NNN-nombre>/`.

1. `/spec` crea `spec.md`: qué y por qué, criterios de aceptación, supuestos y preguntas abiertas.
2. **Puerta 1:** el usuario aprueba la spec con `/aprobar spec <nombre>`.
3. `/plan` crea `plan.md` y `tasks.md`: arquitectura, decisiones (ADR), y qué agente y qué modelo hace cada tarea.
4. **Puerta 2:** el usuario aprueba el plan con `/aprobar plan <nombre>`, y la implementación arranca sola.
5. `/implementar` ejecuta las tareas con su agente asignado; `test-engineer` y `reviewer` pasan según `verificacion` (por defecto una vez al final; el riesgo alto se revisa en el momento).
6. `/retro` actualiza `docs/MAPA.md` y propone mejoras al kit, sin aplicarlas.

**Vía corta:** para un cambio de una sola tarea, el usuario puede usar `/rapido`, sin spec ni plan. Solo lo invoca el usuario.

Nadie salta una puerta. Si la spec o el plan cambian de forma relevante, vuelven a estado borrador y necesitan nueva aprobación.

## Contexto del usuario y decisiones

Antes de proponer nada, lee `.forge/perfil-efectivo.md`: qué tiene montado el usuario, sus preferencias y las de este proyecto, el destino y el estilo.

**Escalera de decisión** para dónde se ejecuta, dónde viven los datos, diseño visual, usuarios y acceso, red e integraciones con servicios del usuario:

1. Lo que diga el usuario o la spec aprobada.
2. Lo que diga `[preferencias]` de este proyecto.
3. El perfil del usuario.
4. Si no hay nada y es barato de cambiar: "local primero" (localhost, datos en la carpeta del proyecto, sin usuarios, sin internet), anotado como supuesto.
5. Si es caro de cambiar (exponer a internet, datos personales de otros, tocar su servidor, servicios de pago, borrar o migrar datos): **preguntar antes de seguir**.

Lenguaje, framework, librerías y estructura del código los decide el arquitecto por encaje con la arquitectura, salvo que el usuario los imponga o el repo ya los tenga.

## Valores por defecto y supuestos

- Si el usuario no eligió algo (paleta, estructura, librería), se usa el valor por defecto del kit o del tipo de proyecto.
- Todo valor por defecto aplicado se anota en la spec, en la sección "Supuestos", para que el usuario lo confirme o lo cambie en la puerta 1.

## Memoria del proyecto

- `.forge/arbol.md` (lo genera `forge arbol`; no se edita) lista cada carpeta con sus archivos, líneas y símbolos. Se lee **antes** de Grep o Glob; para una funcionalidad nueva, se busca ahí la carpeta con archivos parecidos y se sigue su patrón.
- `docs/MAPA.md` (60 líneas como máximo) dice qué hay en cada carpeta, los comandos y las trampas. Se lee antes de explorar.
- La memoria de cada agente guarda solo errores repetidos y convenciones, en pocas líneas. Nunca secretos ni datos personales.

## Modelos

- Cada agente tiene un nivel: `razonamiento`, `general` o `rapido`. El archivo de modelos de Forge traduce cada nivel al modelo concreto de la herramienta.
- El arquitecto jefe propone en `plan.md` el agente y el modelo de cada tarea, con su motivo. Esa tabla manda tras la aprobación.
- Nadie cambia la tabla de modelos de un plan aprobado sin preguntar al usuario. Única excepción: si una tarea con `haiku` falla pruebas o revisión, se repite con `sonnet` y se avisa.
- Criterio: el nivel más bajo que resuelva bien la tarea. Las suscripciones tienen cupo.
- **Lanzar un agente cuesta**, aunque no haga nada: sus herramientas y reglas van en cada arranque. Por eso se agrupan tareas en una sola delegación, se continúa con `SendMessage` en vez de lanzar otro, y las tareas mecánicas de un archivo las hace el propio orquestador (`Agente: orquestador`).

## Secretos

- Nunca se muestran, copian, registran ni escriben en archivos valores de secretos.
- Los secretos solo se usan a través de servidores MCP o comandos que los cargan por dentro. El agente conoce el catálogo (qué existe y para qué), nunca el valor.
- No se intenta leer la bóveda, la clave age, `~/.ssh`, archivos `.env` ni variables de entorno con credenciales. Los hooks de Forge lo bloquean.

## Niveles de acción

| Nivel | Qué permite | Quién aprueba |
| --- | --- | --- |
| 0 | Leer: inventario, estado, logs | Nadie |
| 1 | Construir y probar en el proyecto o en un entorno desechable | Nadie |
| 2 | Cambiar algo real: servicios, contenedores, configuración | El usuario, cada vez, con snapshot o copia previa |
| 3 | Borrar almacenamiento, tocar copias de seguridad o el cortafuegos del hipervisor | Solo el usuario, a mano |

El nivel máximo de cada proyecto está en `.forge/forge.toml`. Un hook aplica estos niveles a las herramientas.

## Git

- Commits pequeños, uno por tarea, con mensaje en español que diga qué y por qué.
- Los commits y las PR no llevan líneas `Co-Authored-By` ni firmas de Claude o de otra IA.
- Nunca se hace `push` ni se reescribe historia sin que el usuario lo pida.
