#!/usr/bin/env bash
# Pruebas de extremo a extremo de forge en un HOME temporal.
# Uso: bash tests/test_forge.sh
set -u
KIT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
export HOME="$TMP/home"
export FORGE_CONFIG_DIR="$HOME/.config/forge"
mkdir -p "$HOME/bin"
unset ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN CLAUDE_PROJECT_DIR

# Claude falso: muestra argumentos y variables relevantes
cat > "$HOME/bin/claude" <<'EOF'
#!/usr/bin/env bash
echo "CLAUDE_ARGS=$*"
echo "CLAUDE_CONFIG_DIR=${CLAUDE_CONFIG_DIR:-}"
echo "HA_MCP_URL=${HA_MCP_URL:-}"
EOF
chmod +x "$HOME/bin/claude"
ln -s "$KIT/bin/forge" "$HOME/bin/forge"
export PATH="$HOME/bin:$PATH"

fallos=0
ok()   { echo "  ok   $1"; }
mal()  { echo "  FALLO $1"; fallos=$((fallos+1)); }
esperar() { if eval "$2"; then ok "$1"; else mal "$1"; fi; }

echo "== init y bóveda"
forge init --si >/dev/null
esperar "config creada" '[ -f "$FORGE_CONFIG_DIR/config.toml" ]'
forge secrets init >/dev/null
esperar "clave age creada con 600" '[ "$(stat -c %a "$FORGE_CONFIG_DIR/age-key.txt")" = 600 ]'
esperar "catálogo copiado" '[ -f "$HOME/forge-vault/catalogo.toml" ]'
printf 'https://ha.local/api/webhook/xyz/readonly' | forge secrets add ha-mcp-url --desde-stdin >/dev/null
esperar "secreto cifrado" '[ -f "$HOME/forge-vault/secretos/ha-mcp-url.age" ]'
esperar "valor no está en claro" '! grep -q "ha.local" "$HOME/forge-vault/secretos/ha-mcp-url.age"'
printf 'token-github' | forge secrets add github-casa-os --desde-stdin >/dev/null
forge secrets list | grep -q "ha-mcp-url" && ok "list muestra entradas" || mal "list muestra entradas"
forge secrets add no-existe --desde-stdin </dev/null >/dev/null 2>&1 && mal "rechaza id fuera del catálogo" || ok "rechaza id fuera del catálogo"

echo "== proyectos"
cd "$TMP"
forge new desarrollo demo >/dev/null 2>&1
esperar "estructura creada" '[ -f demo/.forge/forge.toml ] && [ -f demo/AGENTS.md ] && [ -f demo/CLAUDE.md ] && [ -d demo/specs ]'
esperar "agentes generados" '[ -f demo/.claude/agents/reviewer.md ] && [ -f demo/.claude/agents/chief-architect.md ]'
esperar "solo agentes activos" '[ ! -f demo/.claude/agents/homelab-operator.md ]'
esperar "reviewer con opus" 'grep -q "^model: opus$" demo/.claude/agents/reviewer.md'
esperar "backend con sonnet" 'grep -q "^model: sonnet$" demo/.claude/agents/backend-dev.md'
esperar "skills copiadas" '[ -f demo/.claude/skills/spec/SKILL.md ] && [ -f demo/.claude/skills/examen/SKILL.md ] && [ -f demo/.claude/skills/rapido/SKILL.md ]'
esperar "hooks copiados" '[ -f demo/.claude/hooks/guard_secrets.py ]'
esperar "prácticas y exámenes" '[ -f demo/.forge/practicas/seguridad.md ] && [ -d demo/.forge/evals/casos/sql-concatenada ]'
python3 -c "import json;json.load(open('demo/.claude/settings.json'));json.load(open('demo/.mcp.json'))" && ok "JSON válidos" || mal "JSON válidos"
esperar "mcp playwright" 'grep -q "@playwright/mcp@latest" demo/.mcp.json'
esperar "agentes con playwright lo permiten" 'grep -q "mcp__playwright__" demo/.claude/agents/frontend-dev.md'
esperar "agentes con tools" '! grep -L "^tools:" demo/.claude/agents/*.md | grep -q .'
esperar "árbol generado" '[ -s demo/.forge/arbol.md ] && grep -q "^## " demo/.forge/arbol.md'
esperar "árbol fuera de git" 'grep -q "^.forge/arbol.md$" demo/.gitignore'
esperar "design por defecto" '[ -f demo/design/tokens.css ]'
forge new servidor demo >/dev/null 2>&1 && mal "no pisa carpeta existente" || ok "no pisa carpeta existente"

cd "$TMP/demo"
echo "== modelos"
forge model set reviewer rapido >/dev/null
esperar "reviewer pasa a haiku" 'grep -q "^model: haiku$" .claude/agents/reviewer.md'
forge model set backend-dev claude-opus-5-5 >/dev/null
esperar "modelo fijo" 'grep -q "^model: claude-opus-5-5$" .claude/agents/backend-dev.md'
forge model reset reviewer >/dev/null
esperar "reset vuelve a opus" 'grep -q "^model: opus$" .claude/agents/reviewer.md'
forge model list --plano | grep -q "| backend-dev | (fijo) | claude-opus-5-5 | proyecto |" && ok "list --plano" || mal "list --plano"
forge model nivel general opus >/dev/null && forge sync >/dev/null
esperar "nivel global general→opus" 'grep -q "^model: opus$" .claude/agents/frontend-dev.md'
forge model nivel general sonnet >/dev/null && forge sync >/dev/null
forge model set no-existe opus >/dev/null 2>&1 && mal "rechaza agente desconocido" || ok "rechaza agente desconocido"
forge agent new traductor --nivel rapido >/dev/null
esperar "agente propio con haiku" 'grep -q "^model: haiku$" .claude/agents/traductor.md'

echo "== edición a mano protegida"
echo '{"x":1}' > .claude/settings.json
forge sync >/dev/null 2>&1
esperar "copia de settings editado" '[ -f .claude/settings.json.editado-a-mano ]'

echo "== run y suscripción"
ANTHROPIC_API_KEY=sk-falsa forge run >/dev/null 2>&1 && mal "bloquea ANTHROPIC_API_KEY" || ok "bloquea ANTHROPIC_API_KEY"
salida="$(forge run --model sonnet -- -c 2>&1)"
echo "$salida" | grep -q "CLAUDE_ARGS=--model sonnet -c" && ok "pasa modelo y argumentos" || mal "pasa modelo y argumentos"
salida="$(forge run 2>&1)"
echo "$salida" | grep -q "CLAUDE_ARGS=--model sonnet$" && ok "orquestador en sonnet por defecto" || mal "orquestador en sonnet por defecto"
salida="$(forge run -- --model opus 2>&1)"
echo "$salida" | grep -q "CLAUDE_ARGS=--model opus$" && ok "respeta --model tras --" || mal "respeta --model tras --"
esperar "settings sin firma en commits" 'python3 -c "import json;a=json.load(open(\".claude/settings.json\"))[\"attribution\"];assert a[\"commit\"]==a[\"pr\"]==\"\""'

echo "== secretos por proyecto"
cd "$TMP"
forge new servidor infra >/dev/null 2>&1
cd infra
forge exec --env HA_MCP_URL=ha-mcp-url -- printenv HA_MCP_URL >/dev/null 2>&1 && mal "exige secreto permitido" || ok "exige secreto permitido"
python3 - <<'EOF'
import re,pathlib
p=pathlib.Path(".forge/forge.toml"); t=p.read_text()
t=t.replace('permitidos = []','permitidos = ["ha-mcp-url", "github-casa-os"]')
t=t.replace('servidores = []','servidores = ["home-assistant"]')
p.write_text(t)
EOF
v="$(forge exec --env HA_MCP_URL=ha-mcp-url -- printenv HA_MCP_URL 2>&1)"
[ "$v" = "https://ha.local/api/webhook/xyz/readonly" ] && ok "exec entrega el secreto" || mal "exec entrega el secreto ($v)"
forge exec --env GITHUB_TOKEN=github-casa-os -- true >/dev/null 2>&1 && mal "respeta usable_en" || ok "respeta usable_en"
salida="$(forge run 2>&1)"
echo "$salida" | grep -q "HA_MCP_URL=https://ha.local" && ok "run expone secreto http" || mal "run expone secreto http"
grep -q '"url": "${HA_MCP_URL}"' .mcp.json && ok "mcp http con variable" || mal "mcp http con variable"

echo "== hooks"
cd "$TMP/demo"
hook() { echo "$2" | CLAUDE_PROJECT_DIR="$PWD" python3 ".claude/hooks/$1"; echo $?; }
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"printenv"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea printenv" || mal "bloquea printenv"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"echo $HA_MCP_URL"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea variable del catálogo" || mal "bloquea variable del catálogo"
[ "$(hook guard_secrets.py '{"tool_name":"Read","tool_input":{"file_path":"~/.config/forge/age-key.txt"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea leer la clave" || mal "bloquea leer la clave"
[ "$(hook guard_secrets.py '{"tool_name":"Read","tool_input":{"file_path":"/x/.env"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea .env" || mal "bloquea .env"
[ "$(hook guard_secrets.py '{"tool_name":"Read","tool_input":{"file_path":"/x/.env.example"}}' 2>/dev/null | tail -1)" = 0 ] && ok "permite .env.example" || mal "permite .env.example"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"cat .env"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea cat .env" || mal "bloquea cat .env"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"python3 -c \"import os; print(os.environ)\""}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea volcar os.environ" || mal "bloquea volcar os.environ"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"mvn test -Denv=dev && docker compose --env-file x up"}}' 2>/dev/null | tail -1)" = 0 ] && ok "sin falsos positivos con env" || mal "sin falsos positivos con env"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"git status && mvn test"}}' 2>/dev/null | tail -1)" = 0 ] && ok "permite comandos normales" || mal "permite comandos normales"
[ "$(hook guard_secrets.py '{"tool_name":"Bash","tool_input":{"command":"age -d -i k x.age"}}' 2>/dev/null | tail -1)" = 2 ] && ok "bloquea age -d" || mal "bloquea age -d"
cd "$TMP/infra"
r="$(hook guard_actions.py '{"tool_name":"mcp__home-assistant__ha_call_service","tool_input":{}}' 2>/dev/null)"
echo "$r" | grep -q '"deny"' && ok "nivel 2 denegado con nivel_max 0" || mal "nivel 2 denegado con nivel_max 0"
sed -i 's/^nivel_max = 0/nivel_max = 2/' .forge/forge.toml
r="$(hook guard_actions.py '{"tool_name":"mcp__home-assistant__ha_call_service","tool_input":{}}' 2>/dev/null)"
echo "$r" | grep -q '"ask"' && ok "nivel 2 pregunta con nivel_max 2" || mal "nivel 2 pregunta con nivel_max 2"
r="$(hook guard_actions.py '{"tool_name":"Bash","tool_input":{"command":"pct destroy 105"}}' 2>/dev/null)"
echo "$r" | grep -q '"deny"' && ok "nivel 3 siempre denegado" || mal "nivel 3 siempre denegado"
r="$(hook guard_actions.py '{"tool_name":"Read","tool_input":{"file_path":"x"}}' 2>/dev/null)"
[ "$(echo "$r" | tail -1)" = 0 ] && ok "lectura sin decisión" || mal "lectura sin decisión"
echo '{"hook_event_name":"Stop","session_id":"s1"}' | CLAUDE_PROJECT_DIR="$PWD" python3 .claude/hooks/log_session.py
esperar "registro de sesión" 'grep -q "\"sesion\": \"s1\"" .forge/logs/sesiones.jsonl'

echo "== perfil"
cd "$TMP"
forge perfil init --ruta "$HOME/mi-perfil" >/dev/null 2>&1
esperar "perfil creado" '[ -f "$HOME/mi-perfil/preferencias.toml" ] && [ -f "$HOME/mi-perfil/destinos/local.md" ]'
esperar "ruta en la config" 'grep -q "mi-perfil" "$FORGE_CONFIG_DIR/config.toml"'
esperar "skills de usuario enlazadas" '[ -L "$HOME/.claude/skills/forge-perfil" ] && [ -f "$HOME/.claude/skills/forge-estilo/SKILL.md" ]'
[ "$(forge perfil ruta)" = "$HOME/mi-perfil" ] && ok "perfil ruta" || mal "perfil ruta"
echo "/* estilo de Diego */ :root{--color-acento:#ff5500}" > "$HOME/mi-perfil/estilos/principal/tokens.css"
echo '**Estado:** definido (2026-11-29)' > "$HOME/mi-perfil/estilos/principal/DESIGN.md"
mkdir -p "$HOME/mi-perfil/estilos/web" && echo ":root{--color-acento:#00aa66}" > "$HOME/mi-perfil/estilos/web/tokens.css"
printf '# Destino: aws\n\nDespliegue en AWS con el secreto aws-deploy.\n' > "$HOME/mi-perfil/destinos/aws.md"
echo "x" > "$HOME/mi-perfil/estilos/principal/referencias/captura.png"
forge perfil init >/dev/null 2>&1
esperar "init respeta lo existente" 'grep -q "estilo de Diego" "$HOME/mi-perfil/estilos/principal/tokens.css"'
forge perfil show | grep -q "principal .*definido.*1 referencias" && ok "perfil show" || mal "perfil show"
forge new desarrollo con-perfil >/dev/null 2>&1
esperar "proyecto hereda el estilo" 'grep -q "estilo de Diego" con-perfil/design/tokens.css'
esperar "contexto efectivo generado" 'grep -q "| destino | local | perfil |" con-perfil/.forge/perfil-efectivo.md'
esperar "escalera de decisión" 'grep -q "Escalera de decisión" con-perfil/.forge/perfil-efectivo.md'
cd con-perfil
forge pref set destino aws >/dev/null 2>&1
esperar "destino por proyecto" 'grep -q "| destino | aws | proyecto |" .forge/perfil-efectivo.md && grep -q "aws-deploy" .forge/perfil-efectivo.md'
forge pref set estilo web >/dev/null 2>&1
esperar "estilo por proyecto" 'grep -q "#00aa66" design/tokens.css && [ -f design/tokens.css.anterior ]'
forge pref reset destino >/dev/null 2>&1
esperar "reset vuelve al perfil" 'grep -q "| destino | local | perfil |" .forge/perfil-efectivo.md'
forge pref list | grep -q "estilo .*web .*proyecto" && ok "pref list" || mal "pref list"
forge pref list | grep -q "verificacion .*final" && ok "verificación final por defecto" || mal "verificación final por defecto"
forge pref set verificacion bloques >/dev/null 2>&1
esperar "cambia la verificación" 'grep -q "| verificacion | bloques | proyecto |" .forge/perfil-efectivo.md'
forge pref set verificacion siempre >/dev/null 2>&1 && mal "rechaza verificación no válida" || ok "rechaza verificación no válida"
forge pref reset verificacion >/dev/null 2>&1
cd "$TMP"
forge new desarrollo con-flags --estilo web --destino aws >/dev/null 2>&1
esperar "new con --estilo y --destino" 'grep -q "#00aa66" con-flags/design/tokens.css && grep -q "| destino | aws | proyecto |" con-flags/.forge/perfil-efectivo.md'
forge doctor 2>/dev/null | grep -q "estilo principal: definido" && ok "doctor revisa el perfil" || mal "doctor revisa el perfil"
cd con-perfil
rm -rf design
forge sync >/dev/null 2>&1
esperar "sync repone design/ si se borra" '[ -f design/tokens.css ] && grep -q "#00aa66" design/tokens.css'
forge doctor 2>/dev/null | grep -q "sin arranque" && ok "doctor avisa sin arranque" || mal "doctor avisa sin arranque"
echo "# Arranque" > .forge/arranque.md
forge doctor 2>/dev/null | grep -q "arranque del proyecto confirmado" && ok "doctor ve el arranque" || mal "doctor ve el arranque"
esperar "skill arranque copiada" '[ -f .claude/skills/arranque/SKILL.md ]'
esperar "perfil accesible desde el proyecto" 'grep -q additionalDirectories .claude/settings.json'
cd "$TMP"

echo "== adopt y doctor"
mkdir -p "$TMP/existente" && cd "$TMP/existente" && echo "# mío" > CLAUDE.md
forge adopt hardware >/dev/null 2>&1
esperar "adopt no pisa CLAUDE.md" 'grep -q "# mío" CLAUDE.md && [ -f CLAUDE.forge.md ]'
esperar "adopt hardware" 'grep -q "firmware-dev" .forge/forge.toml && [ -f .claude/agents/firmware-dev.md ]'
cd "$TMP/demo"
forge doctor >/dev/null 2>&1; [ $? -le 1 ] && ok "doctor se ejecuta" || mal "doctor se ejecuta"

echo
if [ "$fallos" -eq 0 ]; then echo "Todas las pruebas pasan."; else echo "$fallos pruebas fallan."; fi
exit "$fallos"
