#!/usr/bin/env python3
"""Hook de registro de Forge (Stop y PostToolUseFailure).

Añade una línea JSON a .forge/logs/sesiones.jsonl con la fecha, el evento, la
sesión, la herramienta y el agente. Nunca guarda la entrada de las herramientas,
para no registrar datos sensibles. Lo usa /retro.
"""
import datetime as dt
import json
import os
import sys
from pathlib import Path


def main():
    try:
        datos = json.load(sys.stdin)
    except (ValueError, OSError):
        sys.exit(0)
    raiz = Path(os.environ.get("CLAUDE_PROJECT_DIR") or datos.get("cwd") or os.getcwd())
    if not (raiz / ".forge").is_dir():
        sys.exit(0)
    registro = {
        "fecha": dt.datetime.now().isoformat(timespec="seconds"),
        "evento": datos.get("hook_event_name"),
        "sesion": datos.get("session_id"),
        "herramienta": datos.get("tool_name"),
        "agente": datos.get("agent_type"),
    }
    if datos.get("hook_event_name") == "PostToolUseFailure":
        registro["error"] = str(datos.get("error", ""))[:200]
    registro = {k: v for k, v in registro.items() if v}
    try:
        carpeta = raiz / ".forge" / "logs"
        carpeta.mkdir(parents=True, exist_ok=True)
        with open(carpeta / "sesiones.jsonl", "a", encoding="utf-8") as f:
            f.write(json.dumps(registro, ensure_ascii=False) + "\n")
    except OSError:
        pass
    sys.exit(0)


if __name__ == "__main__":
    main()
