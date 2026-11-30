---
name: forge-estilo
description: Genera un estilo visual de Forge (tokens.css, tokens.json y DESIGN.md) a partir de las referencias del usuario (capturas, paletas exportadas, tipografías). Sirve para el perfil o para el design/ de un proyecto concreto.
argument-hint: "<nombre-del-estilo> [perfil|proyecto]"
disable-model-invocation: true
---

# /forge-estilo: estilo a partir de tus referencias

Argumentos: $ARGUMENTS (nombre del estilo y destino: `perfil`, por defecto, o `proyecto`).

1. Carpeta de trabajo:
   - `perfil`: `<ruta del perfil>/estilos/<nombre>/` (la ruta sale de `forge perfil ruta`).
   - `proyecto`: `design/` del proyecto actual, con sus referencias en `design/referencias/`.
   Créala si no existe.
2. Lee todo lo que haya en `referencias/`: imágenes (capturas, paletas), archivos de paleta exportados (CSS, JSON, ASE como texto), notas. Si el usuario pegó una imagen en la conversación, úsala también. Si no hay referencias, dilo y para.
3. Extrae: colores (fondo, superficie, borde, texto, texto suave, acento y su texto, éxito, aviso, error), tipografías (familia, pesos, tamaños), espaciado, radios, sombras y el tono general.
4. Completa lo que falte a partir de lo extraído (modo oscuro, colores de estado, escala de espaciado) y anótalo como **supuesto** en `DESIGN.md`.
5. Comprueba el contraste de texto sobre fondo y de texto de acento sobre acento: mínimo 4,5:1. Si no llega, ajusta el tono lo justo y anótalo.
6. Escribe:
   - `tokens.css` con **los mismos nombres de variable** que los tokens del kit (`--color-fondo`, `--color-acento`, `--fuente-base`, `--esp-4`, `--radio`...), con bloque `@media (prefers-color-scheme: dark)`.
   - `tokens.json` con los mismos valores en formato neutro: `{"color": {"claro": {...}, "oscuro": {...}}, "tipografia": {...}, "espaciado": {...}, "forma": {...}}`.
   - `DESIGN.md`: estado `definido (AAAA-MM-DD)`, origen (qué referencias), principios, tono, tipografías con su enlace (por ejemplo, Google Fonts), qué evitar y la lista de supuestos.
7. Muestra un resumen en texto: acento, tipografías y supuestos. **No generes vista previa** salvo que el usuario la pida; si la pide, una sola página HTML en la misma carpeta (`preview.html`) que se abre con `xdg-open`.

## Reglas

- Un solo color de acento salvo que las referencias digan claramente otra cosa.
- No copies logotipos ni marcas de las referencias; solo su estilo.
