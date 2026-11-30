#!/usr/bin/env python3
"""Hook PreToolUse de Forge: aplica los niveles de acción del proyecto.

Lee [proyecto].nivel_max y [niveles] de .forge/forge.toml:
  denegar   = patrones de acciones de nivel 3 (siempre bloqueadas)
  preguntar = patrones de acciones de nivel 2 (piden confirmación si el
              proyecto permite nivel 2; si no, se bloquean)
Los patrones son expresiones regulares sobre el nombre de la herramienta
(p. ej. mcp__home-assistant__ha_call_service) o sobre "Bash:<comando>".
"""
import json
import os
import re
import sys
from pathlib import Path

try:
    import tomllib
except ImportError:
    sys.exit(0)


def buscar_proyecto(inicio):
    p = Path(inicio).resolve()
    for d in [p, *p.parents]:
        f = d / ".forge" / "forge.toml"
        if f.is_file():
            return f
    return None


def decidir(decision, motivo):
    print(json.dumps({"hookSpecificOutput": {
        "hookEventName": "PreToolUse",
        "permissionDecision": decision,
        "permissionDecisionReason": motivo,
    }}, ensure_ascii=False))
    sys.exit(0)


def coincide(patrones, objetivo):
    for patron in patrones:
        try:
            if re.search(patron, objetivo):
                return patron
        except re.error:
            print(f"Forge: patrón no válido en [niveles]: {patron}", file=sys.stderr)
    return None


def main():
    try:
        datos = json.load(sys.stdin)
    except (ValueError, OSError):
        sys.exit(0)
    raiz = os.environ.get("CLAUDE_PROJECT_DIR") or datos.get("cwd") or os.getcwd()
    fichero = buscar_proyecto(raiz)
    if not fichero:
        sys.exit(0)
    try:
        with open(fichero, "rb") as f:
            cfg = tomllib.load(f)
    except (OSError, ValueError):
        sys.exit(0)

    niveles = cfg.get("niveles", {})
    nivel_max = int(cfg.get("proyecto", {}).get("nivel_max", 0))
    herramienta = datos.get("tool_name", "")
    entrada = datos.get("tool_input") or {}
    objetivo = f"Bash:{entrada.get('command', '')}" if herramienta == "Bash" else herramienta

    patron = coincide(niveles.get("denegar", []), objetivo)
    if patron:
        decidir("deny", f"Acción de nivel 3 bloqueada por Forge (regla: {patron}). "
                        "Si de verdad hace falta, la hace el usuario a mano.")

    patron = coincide(niveles.get("preguntar", []), objetivo)
    if patron:
        if nivel_max < 2:
            decidir("deny", f"Acción de nivel 2 y este proyecto permite como máximo nivel "
                            f"{nivel_max} (regla: {patron}). Súbelo en .forge/forge.toml si procede.")
        decidir("ask", "Acción de nivel 2 sobre algo real. Confirma que hay snapshot o copia "
                       "y que sabes cómo revertirla antes de aprobar.")
    sys.exit(0)


if __name__ == "__main__":
    main()
