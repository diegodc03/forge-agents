
## Reglas del tipo de proyecto: hardware

- Las decisiones físicas que no se pueden deshacer (cableado empotrado, cajas, conductos, topología de buses) van siempre a ADR antes de ejecutarse.
- Cada valor eléctrico cita su hoja de datos. Si falta, se marca como dato por confirmar.
- Nodos en sitios de difícil acceso: OTA con reversión segura obligatoria.
- Secretos del firmware (Wi-Fi, claves OTA, tokens) fuera de git: `secrets.yaml` de ESPHome u otro mecanismo equivalente.
- Flashear o escribir en un dispositivo es una acción real: se confirma antes. Borrar la flash entera o quemar eFuses nunca lo hace el agente.
- Vehículos: solo lectura del bus salvo decisión explícita, y vigilancia del consumo en reposo.
- Esquemas y PCB con KiCad mediante `kicad-cli` para ERC, DRC y exportaciones.
