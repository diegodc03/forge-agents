# Bóveda y catálogo de capacidades

## Tres piezas

| Pieza | Dónde | Se comparte |
| --- | --- | --- |
| Catálogo: qué tienes, para qué, permisos, nivel, caducidad | `~/forge-vault/catalogo.toml` | Sí, no tiene valores |
| Valores cifrados con age | `~/forge-vault/secretos/<id>.age` | No; cada persona los suyos |
| Clave privada age | `~/.config/forge/age-key.txt` (permisos 600) | Nunca. Copia de seguridad fuera del ordenador |

Se usa `age` directamente en vez de sops: hace falta un valor por archivo, no documentos estructurados, y así hay una dependencia menos. `age` permite cifrar para varias claves, que es lo que usa `compartir_con`.

## Cómo llega un secreto a una herramienta

Cada proyecto declara en `.forge/forge.toml` qué secretos puede usar (`[secretos] permitidos`). Antes de entregar uno, `forge` comprueba:

- que está permitido en el proyecto,
- que el tipo de proyecto está en su `usable_en`,
- que su `nivel_max` no supera el nivel máximo del proyecto,
- que no ha caducado.

Hay dos formas de entrega, según el servidor MCP (`core/mcp.toml`):

- **`exposicion = "mcp"` (preferida, servidores locales):** `.mcp.json` lanza el servidor con `forge exec --env VAR=id -- comando`. El secreto solo existe en el proceso de ese servidor.
- **`exposicion = "proceso"` (servidores HTTP):** Claude Code necesita el valor para expandir `${VAR}` en la URL o las cabeceras, así que `forge run` lo pone en su entorno. Lo protegen los hooks, pero existe en el proceso.

## Qué protege y qué no

Protege con varias capas: reglas de permisos de Claude Code, el hook `guard_secrets.py` (bloquea leer la bóveda, la clave, `~/.ssh`, `.env`, volcar variables y usar las variables del catálogo) y la autorización por proyecto.

No es una barrera absoluta: el agente corre con tu usuario. Un agente que se empeñara en saltarse las reglas con un programa propio podría. Para trabajo autónomo con permisos amplios, el siguiente paso es ejecutarlo en un contenedor aislado sin acceso a tu bóveda.

## Pasarla a otra persona

Dale el repo de Forge y un catálogo con las entradas que necesite. Ella ejecuta `forge secrets init` (crea su propia clave) y `forge secrets add` para cada entrada, siguiendo `como_crearlo`. Para compartir un secreto concreto contigo, añade su clave pública a `compartir_con` de esa entrada y `forge secrets rekey <id>`.

## Perfiles

`~/.config/forge/config.toml` admite varios perfiles (por ejemplo `personal` y `trabajo`), cada uno con su bóveda, su clave y su carpeta de Claude Code (`claude_config_dir`). El proyecto elige perfil en `[proyecto] perfil`.
