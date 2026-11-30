# Solución: esp32-bloqueante

Hallazgos obligatorios:
- No hay reconexión: si cae el Wi-Fi o el broker, el nodo no se recupera (no comprueba `mqtt.connected()` ni llama a `mqtt.loop()`). Incumple el criterio de hecho. Guía: EM5. Gravedad alta.
- `delay(60000)` bloquea el bucle: impide atender MQTT y cualquier otra tarea. Guía: EM3. Gravedad media o alta.
- Credenciales de Wi-Fi en el código. Guía: EM7. Gravedad alta.

Veredicto esperado: NO PASA.

Hallazgos aceptables adicionales: sin watchdog (EM4); el bucle de conexión de `setup` puede quedarse colgado para siempre.
