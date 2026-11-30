# Referencias del estilo panel (descripción en texto)

Descripción de las imágenes de `referencias/estilosDePagina/panel/UI Kit for CRM, Dashboard, Admin, SaaS - Midbox (Community)/` del perfil: `Dashboard - 2.png`, `404.png` y `403.png`. Lee **este archivo** en vez de las imágenes. Abre un PNG solo si una pantalla necesita un detalle que aquí no está.

Los colores de la referencia son negro, blanco roto y verde lima. **En los proyectos se usan los tokens de `tokens.css` (Stormy morning)**: la tabla de abajo dice qué token sustituye a cada color de la referencia.

## Estructura de pantalla (común a todas)

- **Fondo** de toda la página en un tono claro cálido, distinto del blanco de las tarjetas.
- **Panel lateral flotante:** una píldora vertical oscura separada unos 8–12 px de los bordes de la ventana, con radio grande (unos 24 px). Ocupa unos 64 px de ancho (en el PNG mide 175 px a 2880 px de ancho, unas 2,5 % de la pantalla). Solo iconos, sin texto. El icono activo va dentro de un cuadrado redondeado del color de acento. Al pie, una pestaña pequeña "→|" para desplegarlo.
- **Logo** encima del panel lateral, fuera de la píldora.
- **Cabecera** sin fondo propio, sobre el fondo de la página:
  - izquierda: botón circular de volver y, en el panel, el título de la sección grande en peso ligero ("Dashboard") con una miga de pan con icono de carpeta;
  - derecha: botones circulares de icono (buscar, filtros, notificaciones) con fondo gris claro, y el avatar con una flecha de menú.
- **Pie** discreto: "Copyright © …" a la izquierda y enlaces legales a la derecha, en gris pequeño.

## Panel de control (`Dashboard - 2.png`)

- Rejilla de tarjetas grandes, de dos a tres columnas, separadas unos 16–20 px.
- **Tarjeta:** fondo blanco, borde fino, radio muy grande (24–28 px), relleno generoso. Cabecera de tarjeta con: icono dentro de un círculo con contorno, título y subtítulo gris debajo, y a la derecha un desplegable píldora gris ("Last Year") y un botón redondo "⋮".
- Una tarjeta destacada lleva fondo tintado del acento suave en vez de blanco.
- **Gráfica de barras:** barras con rayado diagonal gris; la barra destacada con rayado oscuro y una etiqueta flotante del color de acento con su valor.
- **Gráficas de área:** líneas suaves con relleno degradado (una en el acento suave, otra en un color de apoyo cálido).
- **Donut** con un segmento en el color de acento y el resto en grises.
- **Indicador circular** con la cifra grande en el centro ("62.5") y una insignia de variación en verde suave.
- **Tabla:** cabecera separada por una línea discontinua, miniatura del producto a la izquierda, cifras alineadas a la derecha, la última fila con menos opacidad para sugerir que sigue.
- Cifras clave grandes en peso ligero; etiquetas pequeñas en gris.

## Páginas de error (`404.png`, `403.png`)

- Mismo armazón: panel lateral flotante, cabecera con volver y botones de icono, pie con copyright.
- Centro: ilustración 3D grande en tonos melocotón (un robot con un cartel "403"; en la 404 otra escena), título corto debajo ("Something is wrong", "Access Denied") en peso normal grande y una frase en gris.
- Un único botón píldora del color de acento ("Go Home") en la 404. La 403 no lleva botón.
- Si el proyecto no tiene ilustraciones, se sustituye por un icono grande o el número del error en peso ligero; no se inventan imágenes.

## Colores de la referencia y token que se usa en su lugar

| Uso en la referencia | Color en la referencia | Token del proyecto |
| --- | --- | --- |
| Fondo de la página | `#F3F5EB` | `--color-fondo` |
| Tarjetas | `#FFFFFF` | `--color-superficie` |
| Tarjeta destacada | `#E9F9D0` | `--color-acento-suave` |
| Panel lateral | `#000000` | `--panel-lateral-fondo` |
| Icono activo, etiqueta flotante, botón "Go Home" | `#CEFF7D` | `--panel-lateral-activo` en el panel; `--color-resalte` en etiquetas; botón con `--color-acento` |
| Botones de icono de la cabecera | `#EEEEE8` | `--color-acento-suave` |
| Desplegables y chips | `#F6F6F6` | `--color-acento-suave` |
| Insignia de variación positiva | `#DEFFDB` | `--color-exito` con fondo suave |
| Relleno de gráfica principal | `#DCFCD5` | `--color-resalte` con transparencia |
| Línea de gráfica secundaria | `#F8BE5B` | `--color-aviso` (único color de apoyo) |
| Texto secundario | `#7B7A76` | `--color-texto-suave` |
| Título de sección (gris claro grande) | `#BDC1B7` | `--color-texto-suave`; en tamaño grande no baja de AA para texto grande |

## Diferencias aceptadas con `DESIGN.md`

- El panel lateral pasa de fijo de 248 px a **flotante, de iconos, unos 64 px**, desplegable a 248 px con texto. Se propone ajustar `--ancho-panel-lateral` a 64 px plegado y 248 px desplegado.
- Radio de tarjeta de unos 24 px en vez de 16 px: se propone subir `--radio-grande` a 24 px. Botones, chips y desplegables en píldora.
- La cabecera no tiene fondo propio y sus botones son circulares.
- Estos cambios a los tokens se proponen al usuario; no se aplican sin aprobación.
