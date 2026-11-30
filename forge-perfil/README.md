# Tu perfil de Forge

Esto es lo que Forge sabe de ti y de tu entorno. Se usa en todos tus proyectos **cuando un proyecto no dice otra cosa**. Cada proyecto puede cambiar cualquier valor en su `.forge/forge.toml`, sección `[preferencias]`, sin tocar este perfil.

| Archivo o carpeta | Qué guarda |
| --- | --- |
| `entorno.md` | Qué tienes montado: equipos, servidor, servicios, acceso remoto |
| `preferencias.toml` | Valores por defecto: destino, estilo, datos, acceso, red, idioma, licencia |
| `destinos/<nombre>.md` | Cómo se ejecuta o despliega en cada sitio (local, proxmox, aws...) |
| `estilos/<nombre>/` | Estilos visuales: `DESIGN.md`, `tokens.css`, `tokens.json` y `referencias/` |

Nunca escribas aquí contraseñas, tokens ni claves. Si un destino necesita credenciales, se nombra la entrada del catálogo de la bóveda (por ejemplo `proxmox-ro`).

Para rellenarlo o cambiarlo: abre Claude Code y usa `/forge-perfil`. Para crear un estilo a partir de tus referencias: `/forge-estilo <nombre>`.
