# Instalación de Forge, paso a paso

Cada fase deja algo funcionando. No pases a la siguiente hasta que `forge doctor` no dé errores en lo que llevas.

## Fase 0: requisitos

```bash
claude --version          # Claude Code instalado; dentro, /login con tu suscripción
python3 --version         # 3.11 o superior
git --version
sudo apt install age      # cifrado de la bóveda
node --version            # opcional: MCP de Playwright y otros con npx
```

Comprueba que **no** tienes `ANTHROPIC_API_KEY` en tu `~/.bashrc` ni en el entorno (`echo $ANTHROPIC_API_KEY` debe salir vacío). Si existe, Claude Code la usaría en lugar de la suscripción.

## Fase 1: el comando forge

```bash
cd ~/projects/forge
bash install.sh            # da permisos de ejecución y enlaza ~/.local/bin/forge
bash tests/test_forge.sh   # pruebas del kit en un entorno temporal; deben pasar todas
git init && git add . && git commit -m "Forge 0.1.0"   # el kit es tu repo
forge init                 # crea ~/.config/forge/config.toml
forge doctor
```

## Fase 2: la bóveda

```bash
forge secrets init         # crea tu clave age y ~/forge-vault con un catálogo de ejemplo
```

1. **Copia de seguridad de la clave** `~/.config/forge/age-key.txt` fuera del ordenador. Sin ella no se pueden recuperar los secretos.
2. Edita `~/forge-vault/catalogo.toml`: borra lo que no uses y declara tus servicios (cambia `PROXMOX_IP` por la IP real).
3. Crea cada credencial con permisos mínimos siguiendo su `como_crearlo`, y guárdala:

```bash
forge secrets add proxmox-ro     # pide el valor sin mostrarlo
forge secrets list
forge secrets check              # ejecuta la prueba de cada entrada
```

4. Opcional: versiona la bóveda en un repo git **privado** (`cd ~/forge-vault && git init`). Los valores están cifrados; el catálogo no tiene secretos.

## Fase 2b: tu perfil

```bash
forge perfil init --ruta ~/Documentos/IA/forge-perfil
```

Crea tu perfil (entorno, preferencias por defecto, destinos y estilos) y deja disponibles en todos tus proyectos las skills `/forge-perfil` y `/forge-estilo`.

1. Mete tus referencias de estilo (capturas, paletas exportadas, tipografías) en `~/Documentos/IA/forge-perfil/estilos/principal/referencias/`.
2. Abre `claude` y ejecuta `/forge-perfil`: te pregunta por bloques cortos tu entorno y tus preferencias, y genera el estilo a partir de tus referencias.
3. `forge perfil show` y `forge doctor` para comprobarlo.

Cada proyecto hereda el perfil y puede cambiar cualquier valor: `forge new desarrollo web --estilo marketing --destino aws`, o dentro del proyecto `forge pref set destino aws`.

## Fase 3: primer proyecto

```bash
cd ~/projects
forge new desarrollo lista-compra
cd lista-compra
forge run
```

Dentro de Claude Code:

```
/spec Lista de la compra compartida que funcione sin conexión
/aprobar spec 001
/plan 001
/aprobar plan 001        # arranca /implementar solo
```

Para un repo que ya existe (por ejemplo la app de culling o el cuaderno del coche): `cd` al repo y `forge adopt desarrollo`.

## Fase 4: plugins y skills externas

Se instalan una vez, a nivel de usuario, dentro de Claude Code. Los comandos están comprobados en su documentación oficial.

```
/plugin marketplace add forrestchang/andrej-karpathy-skills
/plugin install andrej-karpathy-skills@karpathy-skills

/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace

/plugin marketplace add Leonxlnx/taste-skill
/plugin install taste-skill@taste-skill
```

En la terminal:

```bash
claude plugin install figma@claude-plugins-official   # luego /plugin > figma > iniciar sesión
npx ctx7 setup --claude                               # Context7: elige "CLI + Skills" (Node 22.13+)
```

Impeccable se instala por proyecto, desde la raíz de cada proyecto con interfaz:

```bash
npx impeccable skills install      # y dentro de Claude Code: /impeccable init
```

Superpowers trae su propio método (brainstorming, planes). En proyectos de Forge, el `CLAUDE.md` deja claro que el flujo y las puertas de Forge mandan.

**Pendientes de comprobar antes de instalar:** la skill de Emil Kowalski (`emil-design-eng`, comando sin confirmar), claude-code-setup y PlatformIO MCP.

## Fase 5: servidores MCP por proyecto

Context7 no está en esta lista: se usa en modo CLI + Skills, instalado una vez para todos los proyectos.

No se instalan a mano: cada proyecto los elige en `.forge/forge.toml` y `forge sync` genera `.mcp.json`.

```toml
[mcp]
servidores = ["playwright", "figma"]
```

Disponibles: `playwright`, `figma`, `home-assistant`, `esp-idf`, `freecad`. `proxmox` está marcado como pendiente hasta elegir y evaluar un servidor.

- **Home Assistant:** necesita la integración HA-MCP (Home Assistant 2026.11.0 o superior) y el secreto `ha-mcp-url` con la URL terminada en `/readonly`. Tu desktop muestra ahora mismo el MCP local `ha-mcp` con error de conexión; con Forge se usa por URL y no hace falta ese local.
- **ESP-IDF:** necesita ESP-IDF 6.0 o superior instalado con EIM.
- **FreeCAD:** necesita el complemento de FreeCAD con su servidor RPC arrancado.

La primera vez, Claude Code pide aprobar los servidores del `.mcp.json` del proyecto.

## Fase 6: extras

```bash
npx ccusage@latest                 # consumo de tu suscripción (ventanas de 5 horas)
pip install graphifyy && graphify install    # grafo del código; luego /graphify . en el proyecto
```

Detección de secretos antes de cada commit, en cada repo, con [pre-commit](https://pre-commit.com):

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/gitleaks/gitleaks
    rev: v8.24.2
    hooks:
      - id: gitleaks
```

```bash
pre-commit autoupdate && pre-commit install
```

## Fase 7: medir la competencia

En un proyecto, dentro de Claude Code:

```
/examen            # el revisor con su modelo actual
/examen sonnet     # el mismo examen con otro modelo, para comparar
```

Los resultados quedan en `.forge/evals/resultados/`.
