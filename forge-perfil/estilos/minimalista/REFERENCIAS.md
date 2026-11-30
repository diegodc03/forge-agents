# Referencias del estilo minimalista (descripción en texto)

Descripción de la imagen `referencias/estilosDePagina/minimalista/Minimalist UI Kit.png` del perfil (Minimalist UI Kit de Figma). Lee **este archivo** en vez de la imagen. Abre el PNG solo si una pantalla necesita un detalle que aquí no está.

Los colores de la referencia son grises y negro. **En los proyectos se usan los tokens de `tokens.css` (Stormy morning)**: la tabla de abajo dice qué token sustituye a cada color de la referencia.

## Sensación general

- Lienzo blanco, tarjetas blancas con borde muy fino (casi invisible) y sin sombra apreciable.
- Contraste por negro sobre blanco: el negro es el único color de acción. Todo lo demás es gris claro.
- Mucho aire: separación generosa entre bloques (24–32 px) y dentro de las tarjetas (20–24 px de relleno).
- Formas redondeadas: tarjetas con radio de unos 16 px; botones, campos, chips y búsqueda en forma de **píldora** (radio completo).
- Tipografía sans geométrica de peso ligero o normal; las cifras grandes en peso ligero.

## Componentes que aparecen

| Componente | Cómo es en la referencia |
| --- | --- |
| Botón principal | Píldora negra, texto blanco, unos 40 px de alto. Variante ancha a todo el ancho ("Pay"). |
| Botón secundario | Píldora gris muy claro, texto negro. Variante solo borde (contorno fino, fondo blanco). |
| Campo de texto | Píldora o rectángulo muy redondeado, fondo blanco, borde fino gris, etiqueta encima en gris. Campos grandes en formularios de pago. |
| Búsqueda | Campo píldora con icono de lupa y un botón píldora negro "Search" pegado a la derecha. |
| Chips de filtro | Píldoras: el activo negro con texto blanco y una "×"; los inactivos gris claro. |
| Pestañas | Control segmentado: fondo gris claro, la pestaña activa en blanco o gris un punto más oscuro. |
| Interruptores y casillas | Negros cuando están activos; grises con borde cuando no. |
| Menú contextual | Tarjeta blanca; el elemento seleccionado es una píldora negra; "Delete" al final en rojo apagado. |
| Modal | Tarjeta blanca centrada; acciones abajo a la derecha: "Cancel" como texto y "Confirm" como botón negro. |
| Notificación | Píldora horizontal con avatares superpuestos y texto corto. |
| Avatares | Círculos grises con iniciales en negro. |
| Paginación | Números sueltos; la página activa en un cuadrado redondeado con contorno. |
| Tarjeta de cifra | Etiqueta pequeña gris, cifra grande en peso ligero ("$16,249") y variación al lado ("+11.02 %"). |
| Gráfica de líneas | Línea continua (periodo actual) y discontinua (comparación), con degradado muy suave bajo la línea. Ejes y rejilla casi invisibles. |
| Indicador circular | Arco grueso con el porcentaje grande en el centro ("78 %"). |
| Calendario | Rejilla limpia, el día seleccionado en círculo negro con número blanco. |

## Colores de la referencia y token que se usa en su lugar

| Uso en la referencia | Color en la referencia | Token del proyecto |
| --- | --- | --- |
| Fondo del lienzo | `#FFFFFF` | `--color-fondo` |
| Tarjetas | `#FFFFFF` | `--color-superficie` |
| Botón principal, chip activo, interruptor activo | `#1C1C1C` | `--color-acento` y `--color-acento-texto` |
| Botón secundario, fondo de pestañas | `#F2F2F2` | `--color-acento-suave` |
| Pestaña activa | `#F3F3F3` | `--color-superficie` sobre `--color-acento-suave` |
| Bordes | gris muy claro | `--color-borde` |
| Texto secundario, marcadores de campo | `#C6C6C6` | `--color-texto-suave` (la referencia no llega a AA; el token sí) |
| Acción destructiva | `#D3A6A6` | `--color-error` |

## Diferencias aceptadas con `DESIGN.md`

- La referencia usa píldoras en botones y campos: se adopta (`border-radius: 999px` en botones, campos, chips y búsqueda).
- Tarjetas con radio de unos 16 px: se usa `--radio-grande`; si el token vale menos, se propone subirlo, no se cambia sin aprobación.
- Sin sombras, como dice `DESIGN.md`.
