# Forge Agents

Un kit para trabajar con **Claude Code** como si fuera un equipo de agentes siguiendo un flujo de especificaciones (SDD): un arquitecto jefe con especialistas, desarrolladores, revisor y tester. Funciona con tu suscripción de Claude, sin API, y protege tus credenciales para que la IA nunca las vea.

Este repositorio tiene tres piezas que se ven mejor juntas:

| Carpeta | Qué es | Para qué sirve |
| --- | --- | --- |
| [`forge/`](forge/) | **El kit**: comando `forge`, agentes, skills, hooks, plantillas por tipo de proyecto y documentación | Es el programa. Se instala una vez y se usa en todos tus proyectos |
| [`forge-perfil/`](forge-perfil/) | **Ejemplo de perfil personal**: entorno, preferencias, destinos y estilos visuales | Muestra lo que Forge sabe de *ti* y aplica por defecto en cada proyecto |
| [`forge-vault/`](forge-vault/) | **Ejemplo de bóveda de secretos**: catálogo de capacidades y clave pública | Muestra cómo se declaran las credenciales sin exponer nunca su valor |

## La idea en una frase

Forge separa **lo que hace el kit** (`forge/`), **quién eres tú** (`forge-perfil/`) y **qué credenciales tienes** (`forge-vault/`). El kit es igual para todo el mundo; el perfil y la bóveda son los tuyos.

```
forge (terminal) ──> Claude Code con tu suscripción
   │                   ├─ orquestador (sigue CLAUDE.md)
   │                   ├─ subagentes: arquitectos, devs, ui, tester, revisor, operador
   │                   ├─ skills: /spec /aprobar /plan /implementar /revisar /retro /examen
   │                   └─ hooks: protección de secretos, niveles de acción, registro
   ├─ perfil  (forge-perfil)  ──> tus preferencias por defecto
   └─ bóveda  (forge-vault)   ──> catálogo + valores cifrados con age
```

## Flujo de trabajo

1. `/spec <idea>`: se escribe qué y por qué, con supuestos y preguntas.
2. `/aprobar spec NNN`: la apruebas tú.
3. `/plan NNN`: los especialistas aconsejan y el arquitecto jefe escribe el plan y la tabla de **agente, modelo y riesgo** de cada tarea.
4. `/aprobar plan NNN`: revisas y apruebas.
5. `/implementar NNN`: cada tarea la hace su agente con su modelo, luego pruebas y revisión.
6. `/retro NNN`: propuestas de mejora del kit; decides tú.

## Cómo se usan las tres carpetas

### `forge/`: el kit
Contiene el comando `forge` (`bin/forge`), los agentes (`core/agents/`), los skills del flujo (`core/skills/`), los hooks de seguridad (`core/hooks/`) y las plantillas por tipo de proyecto (`templates/`: desarrollo, servidor, hardware, diseño, documentación).
Instalación: [`forge/INSTALL.md`](forge/INSTALL.md). Detalle de comandos y estructura: [`forge/README.md`](forge/README.md). Diseño: [`forge/docs/`](forge/docs/).

### `forge-perfil/`: tu perfil
Es lo que Forge usa **cuando un proyecto no dice otra cosa**:

- `entorno.md`: qué tienes montado (equipos, servidor, red).
- `preferencias.toml`: destino, estilo, datos, acceso, red, idioma, licencia, y qué decide solo el arquitecto frente a lo que siempre pregunta.
- `destinos/`: cómo se ejecuta o despliega en cada sitio (local, Proxmox...).
- `estilos/` y `paletas/`: estilos visuales con `DESIGN.md` y tokens CSS/JSON.

Se crea con `forge perfil init` y se edita con el skill `/forge-perfil`. Un proyecto puede sobrescribir cualquier valor en `.forge/forge.toml`.

### `forge-vault/`: la bóveda
- `catalogo.toml`: declara **qué** credenciales existen (servicio, permisos mínimos, nivel máximo de acción, variable de entorno, caducidad, cómo probarla y cómo crearla). **Nunca contiene valores.**
- `secretos/`: aquí irían los valores cifrados con [age](https://github.com/FiloSottile/age) (`<id>.age`). Está **vacía a propósito** y excluida de git.
- `destinatarios.txt`: clave pública age. Es pública por diseño; la clave privada nunca se sube.

Gestión: `forge secrets init|list|add|check|rm|rekey`. Los hooks impiden que el agente lea el valor: la IA solo ve el catálogo y recibe el secreto como variable de entorno en el momento de usarlo.

## Qué NO está en este repositorio
- Valores de secretos ni claves privadas.
- Los UI Kits de terceros usados como referencia visual (tienen su propia licencia). Los estilos incluyen sus tokens y `DESIGN.md`, pero no esas imágenes.

## Primeros pasos
```bash
git clone https://github.com/diegodc03/forge-agents.git
cd forge-agents/forge
./install.sh          # ver INSTALL.md
forge init
forge perfil init     # crea tu perfil a partir de forge/perfil-plantilla
forge secrets init    # crea tu bóveda
forge new desarrollo mi-proyecto
```

> Los textos y comandos están en español. Para tu propio perfil y bóveda parte de `forge/perfil-plantilla/` y `forge/vault/catalogo.example.toml`, no de las carpetas de ejemplo.
