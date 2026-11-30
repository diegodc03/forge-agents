# Tu perfil y la escalera de decisión

El perfil es lo que Forge sabe de ti: qué tienes montado, qué prefieres por defecto, dónde se despliegan tus proyectos y con qué estilo. Vive fuera del kit (por defecto `~/forge-perfil`; en tu caso `~/Documentos/IA/forge-perfil`) para que el kit siga siendo compartible: cada persona tiene el suyo.

## Capas

kit → perfil → proyecto (`[preferencias]` en `.forge/forge.toml`) → lo que digas en la conversación o en la spec. Cada capa pisa a la anterior. `forge sync` junta todo en `.forge/perfil-efectivo.md`, que es lo que leen los agentes.

## Qué decide quién

| Lo decide el arquitecto | Sale del perfil o del proyecto, o se pregunta |
| --- | --- |
| Lenguaje, framework, librerías, estructura | Destino, datos, acceso, red, estilo, integraciones con tus servicios |

Si falta algo de la columna derecha: si es barato de cambiar se aplica "local primero" y se anota como supuesto; si es caro (internet, datos personales, tu servidor, pago, borrar o migrar datos) se pregunta.

## Estilos

Un estilo es una carpeta `estilos/<nombre>/` con `DESIGN.md`, `tokens.css`, `tokens.json` y `referencias/`. Pones tus referencias y `/forge-estilo <nombre>` genera el resto. Un proyecto copia su estilo a `design/` al crearse; para usar otro, `forge pref set estilo <nombre>` o `/forge-estilo <nombre> proyecto` con referencias propias en `design/referencias/`.

## Destinos

`destinos/<nombre>.md` describe cómo se ejecuta o despliega algo en un sitio: local, tu Proxmox, AWS... Sin secretos: solo el id de la entrada de la bóveda que usa.
