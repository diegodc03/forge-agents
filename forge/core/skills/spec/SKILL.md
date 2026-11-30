---
name: spec
description: Primer paso del flujo SDD de Forge. Crea la especificación (spec.md) de algo nuevo que pide el usuario, con criterios de aceptación, supuestos y preguntas abiertas. Úsala cuando el usuario pida una funcionalidad, un cambio o un proyecto que aún no tiene spec.
argument-hint: "<qué quieres conseguir>"
---

# /spec: crear una especificación

Petición del usuario: $ARGUMENTS

0. Si no existe `.forge/arranque.md`, haz primero el arranque del proyecto siguiendo `.claude/skills/arranque/SKILL.md`. Si existe, léelo junto con `.forge/perfil-efectivo.md` y no vuelvas a preguntar esas decisiones.
1. Busca en `specs/` el número más alto (`NNN-...`) y usa el siguiente, con tres cifras. Elige un nombre corto en minúsculas con guiones. Crea `specs/<NNN-nombre>/`.
2. Delega en el subagente **spec-writer** pasándole la petición, la ruta de la carpeta y el tipo de proyecto de `.forge/forge.toml`. Debe usar la plantilla `.claude/skills/spec/plantilla-spec.md`.
3. Cuando termine, muestra al usuario un resumen de no más de diez líneas: objetivo, número de criterios, supuestos aplicados y preguntas abiertas numeradas.
4. Pide al usuario que responda las preguntas abiertas. Con sus respuestas, actualiza la spec (vuelve a delegar si son cambios grandes).
5. Termina recordando que la spec está en **borrador** y que se aprueba con `/aprobar spec <NNN-nombre>`.

No planifiques ni programes nada en este paso.
