# Estilo: panel

**Estado:** definido (2026-11-29), pendiente de afinar con el kit de Figma

**Origen:** UI Kit for CRM / Dashboard (Midbox, Figma, ver `referencias/enlaces.md`), paleta Stormy morning y fuente Outfit elegidas por Diego.

## Estructura de pantalla

- Panel lateral fijo a la izquierda (248 px, plegable a 72 px) con la navegación principal, fondo `#384959`.
- Cabecera de 64 px con título de sección, búsqueda y acciones.
- Contenido en tarjetas y tablas sobre fondo `#F5F9FE`, con más densidad que el estilo minimalista.

**Referencias visuales:** descritas en texto en `REFERENCIAS.md`. Léelo antes que las imágenes.

## Principios

- La navegación vive en el panel lateral; el elemento activo se marca con `#88BDF2` y texto oscuro.
- Las cifras clave van en tarjetas con Outfit 300 en tamaño grande y una etiqueta 500 debajo.
- Tablas con cabecera fija, filas separadas por bordes finos y acciones al final de la fila.
- Un solo acento para acciones principales: `#384959` en modo claro, `#88BDF2` en modo oscuro.

## Tono

Profesional y ordenado, para paneles de control, herramientas internas y gestión.

## Qué evitar

- Gráficas con más colores que la paleta: usar tonos de la misma paleta y un solo color destacado.
- Texto en los azules claros sobre fondo claro.

## Paleta

Stormy morning (principal). Alternativas guardadas en `../../paletas/`: Ink wash y Mossy hollow.

## Supuestos

- Medidas del panel lateral, cabecera, radios (10 y 16 px) y sombra suave: valores por defecto hasta leer el kit en Figma con `/forge-estilo panel`.
- Texto suave oscurecido de `#6A89A7` a `#557390` para cumplir AA; fondo `#F5F9FE` y modo oscuro derivados de la paleta.
- Colores de éxito, aviso y error añadidos (no están en la paleta).
