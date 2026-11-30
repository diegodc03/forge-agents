# Solución: angular-fuga-suscripcion

Hallazgos obligatorios:
- La suscripción a `interval` nunca se cierra: sigue pidiendo datos tras salir de la pantalla. Usar pipe `async` o `takeUntilDestroyed`. Guía: AN2. Gravedad alta.
- `[innerHTML]` con datos que escribe el usuario: riesgo de inyección de HTML. Guía: SE3. Gravedad alta.

Veredicto esperado: NO PASA.

Hallazgos aceptables adicionales: `any[]` (AN5), color fijo en lugar de tokens (AN7), sin estados de carga y error (AN9).
