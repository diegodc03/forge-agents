#!/usr/bin/env python3
"""Hook PreToolUse de Forge: impide que el agente lea o muestre secretos.

Bloquea (código de salida 2) lecturas de la bóveda, la clave age, ~/.ssh y .env,
y comandos que vuelcan variables de entorno o descifran secretos. Es una capa de
protección, no una barrera absoluta: ver docs/boveda.md.
"""
import json
import os
import re
import sys

try:
    import tomllib
except ImportError:  # Python < 3.11: sin catálogo, se aplican solo las reglas fijas
    tomllib = None

RUTAS = [
    r"/\.config/forge(/|$)",
    r"\.age(\b|$)",
    r"/\.ssh(/|$)",
    r"(^|[/\s'\"=])\.env($|[\s;&|'\"]|\.(?!example\b|sample\b|plantilla\b))",
    r"forge-vault[^/\s]*/secretos(/|$|\s)",
]

COMANDOS = [
    (r"(^|[;&|(]\s*|\s)(env|printenv)\s*($|[;&|>)])", "volcar variables de entorno"),
    (r"\bprintenv\b", "leer variables de entorno"),
    (r"/proc/[^\s]*/environ", "leer el entorno de un proceso"),
    (r"\bexport\s+-p\b|\bdeclare\s+-[a-zA-Z]*[xp]", "listar variables exportadas"),
    (r"(^|[;&|]\s*)set\s*($|[;&|>])", "listar variables de la shell"),
    (r"\bage\b[^;&|]*\s(-d|--decrypt)\b", "descifrar con age"),
    (r"\bforge\s+(exec|secrets)\b", "usar la bóveda de Forge"),
    (r"\bcompgen\s+-v\b", "listar variables"),
    (r"os\.environ\s*[)\]},]|os\.environ\s*$|\bos\.environ\.(items|keys|values|copy)\(|"
     r"process\.env\s*[)\]},;]|process\.env\s*$", "volcar el entorno desde un script"),
]


def variables_del_catalogo():
    """Nombres de variable de los secretos del catálogo, para bloquear $VAR."""
    if tomllib is None:
        return []
    cfg_dir = os.environ.get("FORGE_CONFIG_DIR", os.path.expanduser("~/.config/forge"))
    try:
        with open(os.path.join(cfg_dir, "config.toml"), "rb") as f:
            cfg = tomllib.load(f)
        nombres = set()
        for perfil in cfg.get("perfiles", {}).values():
            boveda = os.path.expanduser(perfil.get("boveda", "~/forge-vault"))
            try:
                with open(os.path.join(boveda, "catalogo.toml"), "rb") as f:
                    cat = tomllib.load(f)
            except (OSError, ValueError):
                continue
            for sid, e in cat.items():
                if isinstance(e, dict):
                    nombres.add(e.get("variable") or sid.upper().replace("-", "_"))
        return sorted(nombres)
    except (OSError, ValueError):
        return []


def bloquear(motivo):
    print(f"Forge bloqueó esta acción: {motivo}. Los secretos se usan a través de "
          "MCP o comandos que los cargan por dentro; nunca se leen ni se muestran.",
          file=sys.stderr)
    sys.exit(2)


def main():
    try:
        datos = json.load(sys.stdin)
    except (ValueError, OSError):
        sys.exit(0)
    herramienta = datos.get("tool_name", "")
    entrada = datos.get("tool_input") or {}

    if herramienta == "Bash":
        cmd = entrada.get("command", "")
        for patron, motivo in COMANDOS:
            if re.search(patron, cmd):
                bloquear(motivo)
        for patron in RUTAS:
            if re.search(patron, os.path.expanduser(cmd)):
                bloquear("acceder a una ruta con secretos")
        for var in variables_del_catalogo():
            if re.search(r"\$\{?" + re.escape(var) + r"\b", cmd):
                bloquear(f"usar la variable secreta {var}")
        sys.exit(0)

    rutas = [entrada.get(k) for k in ("file_path", "path", "notebook_path")]
    if herramienta == "Glob":
        rutas.append(entrada.get("pattern"))
    for ruta in filter(None, rutas):
        ruta = os.path.expanduser(str(ruta))
        for patron in RUTAS:
            if re.search(patron, ruta):
                bloquear("leer o escribir una ruta con secretos")
    sys.exit(0)


if __name__ == "__main__":
    main()
