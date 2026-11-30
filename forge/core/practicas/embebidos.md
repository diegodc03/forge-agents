# Buenas prácticas: firmware y electrónica

- EM1. Cada valor eléctrico (tensión, corriente, pines) coincide con su hoja de datos citada.
- EM2. Niveles lógicos compatibles (3,3 V frente a 5 V) o adaptados.
- EM3. Sin esperas bloqueantes largas en el bucle principal; temporización no bloqueante o tareas.
- EM4. Vigilancia (watchdog) y recuperación ante cuelgues y cortes de alimentación.
- EM5. Reconexión de Wi-Fi, MQTT y buses sin intervención manual.
- EM6. OTA con reversión segura en nodos de difícil acceso.
- EM7. Secretos (Wi-Fi, claves OTA, tokens) fuera de git.
- EM8. Consumo en reposo medido o estimado cuando el equipo funciona con batería o en un coche.
- EM9. Lectura de buses de vehículo en modo solo escucha salvo decisión explícita.
- EM10. La lógica que no depende del hardware se prueba en el ordenador.
- EM11. Esquemas y placas pasan ERC y DRC (`kicad-cli`) sin errores sin justificar.
- EM12. Protecciones: fusible o limitación, protección contra inversión de polaridad y aislamiento donde haya red eléctrica.
