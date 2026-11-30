---
name: forge-perfil
description: Configuración guiada del perfil de Forge del usuario (entorno, preferencias por defecto, destinos de despliegue y estilos). Úsala la primera vez o cuando el usuario quiera revisar o cambiar su perfil.
argument-hint: "[entorno | preferencias | destino <nombre> | estilo <nombre>]"
disable-model-invocation: true
---

# /forge-perfil: tu perfil de Forge

Argumentos: $ARGUMENTS

**Atajo:** si hay argumentos, ve directo a ese bloque y solo a ese: `entorno`, `preferencias`, `destino <nombre>` (crear o cambiar `destinos/<nombre>.md`) o `estilo <nombre>` (seguir `/forge-estilo <nombre>`). Al terminar, recuerda que los proyectos ya creados lo verán tras `forge sync`, y que si quieren usarlo deben cambiarlo con `forge pref set`.

1. Ejecuta `forge perfil ruta` para saber dónde está el perfil y `forge perfil show` para ver qué hay. Si no existe, pide al usuario que ejecute `forge perfil init` en su terminal y para.
2. Lee `README.md`, `entorno.md`, `preferencias.toml` y lo que haya en `destinos/` y `estilos/`.
3. Pregunta **por bloques cortos**, de tres o cuatro preguntas cada vez, y solo lo que falte o el usuario quiera cambiar. Si tienes una herramienta de preguntas con opciones, úsala. Orden:
   1. **Entorno:** equipos, servidor propio y acceso (SSH sí o no), servicios que ya tiene, dónde guarda el código, acceso remoto, hardware.
   2. **Preferencias por defecto:** destino, datos, acceso, red, idioma, licencia. Explica cada opción en una línea.
   3. **Destinos:** `local` existe siempre. Si tiene servidor o nube, crea `destinos/<nombre>.md` con cómo se despliega allí, qué entrada del catálogo de la bóveda usa (solo el id) y qué nivel de acción hace falta.
   4. **Estilo:** pregunta si ya tiene referencias en `estilos/<nombre>/referencias/`. Si las tiene, sigue las instrucciones de `/forge-estilo` para ese estilo. Si no, deja el provisional y dile cómo añadirlas después.
4. Escribe los cambios en los archivos del perfil. En `entorno.md` cambia el estado a "rellenado (AAAA-MM-DD)".
5. Termina con un resumen de no más de diez líneas: qué se aplicará por defecto en un proyecto nuevo y qué preguntará siempre.

## Reglas

- Nunca escribas contraseñas, tokens, claves ni URL privadas con secretos. Para credenciales, nombra la entrada del catálogo de la bóveda.
- No inventes nada del entorno: si el usuario no lo dice, queda en blanco.
- Lo que decide el arquitecto (lenguaje, framework, librerías, estructura) no se pregunta aquí.
