#!/usr/bin/env bash
# Instalador de Forge: enlaza el comando `forge` en ~/.local/bin y comprueba requisitos.
# No instala plugins, MCP ni paquetes del sistema: eso se hace paso a paso con INSTALL.md.
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"

echo "Forge: instalación del comando"

if ! command -v python3 >/dev/null; then
  echo "Falta python3 (sudo apt install python3)"; exit 1
fi
if ! python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 11) else 1)'; then
  echo "Forge necesita Python 3.11 o superior (tienes $(python3 --version))"; exit 1
fi

chmod +x "$KIT/bin/forge" "$KIT/tests/test_forge.sh" "$KIT/core/hooks/"*.py
mkdir -p "$HOME/.local/bin"
ln -sf "$KIT/bin/forge" "$HOME/.local/bin/forge"
echo "  enlazado: ~/.local/bin/forge -> $KIT/bin/forge"

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "  añade ~/.local/bin al PATH:  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc && source ~/.bashrc" ;;
esac

for prog in claude git age age-keygen; do
  if command -v "$prog" >/dev/null; then echo "  ✓ $prog"; else echo "  ✗ falta $prog"; fi
done
command -v age >/dev/null || echo "    instala age con: sudo apt install age"

echo
echo "Siguiente paso: forge init && forge secrets init && forge doctor"
echo "Guía completa: $KIT/INSTALL.md"
