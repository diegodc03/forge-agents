---
name: aprobar
description: Puerta de aprobación humana del flujo SDD de Forge. Marca una spec o un plan como aprobado; al aprobar un plan arranca su implementación. Solo la invoca el usuario.
argument-hint: "spec|plan <NNN-nombre> [sin arrancar]"
disable-model-invocation: true
---

# /aprobar: abrir una puerta del flujo

Argumentos: $ARGUMENTS

1. El primer argumento es la fase (`spec` o `plan`) y el segundo la carpeta (`NNN-nombre`, o solo `NNN`). Si falta algo, pregunta y no hagas nada más.
2. Localiza `specs/<carpeta>/spec.md` o `specs/<carpeta>/plan.md` según la fase.
3. Para `plan`, comprueba antes que la spec está aprobada. Si no lo está, dilo y para.
4. Si quedan preguntas abiertas sin responder en ese archivo, enuméralas y pregunta si aun así se aprueba. Solo continúa si el usuario dice que sí.
5. Cambia la línea `**Estado:** ...` por `**Estado:** aprobada (AAAA-MM-DD)` con la fecha de hoy.
6. Añade una línea a `specs/<carpeta>/registro.md` (créalo si no existe): `- AAAA-MM-DD: <fase> aprobada por el usuario.`
7. Tras la spec, indica el siguiente paso: `/plan <carpeta>`.
8. Tras el plan, muestra la estimación y las paradas previstas (sección "Tamaño y paradas" de `plan.md`) y **arranca sin preguntar** la skill `implementar` con esa carpeta. Si el usuario añadió `sin arrancar`, solo aprueba e indica `/implementar <carpeta>`.
