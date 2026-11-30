# Buenas prácticas: Angular y frontend

- AN1. Componentes pequeños con una responsabilidad; la lógica de datos en servicios.
- AN2. Suscripciones a observables cerradas (pipe `async`, `takeUntilDestroyed` o equivalente); sin fugas.
- AN3. Estado gestionado de forma coherente con el proyecto (signals, servicio con estado o librería ya elegida).
- AN4. Detección de cambios `OnPush` cuando el componente lo permite.
- AN5. Tipado estricto: sin `any` salvo justificación.
- AN6. Formularios reactivos con validación en el cliente y mensajes claros; la validación del servidor sigue mandando.
- AN7. Estilos solo con los tokens de `design/tokens.css`; sin colores ni tamaños sueltos.
- AN8. Accesibilidad: etiquetas en controles, contraste AA, foco visible, navegación con teclado.
- AN9. Estados de pantalla completos: vacío, carga, error, éxito.
- AN10. PWA: estrategia de caché y comportamiento sin conexión definidos; conflictos de sincronización resueltos según la spec.
- AN11. Sin datos sensibles en `localStorage` ni en el código del cliente.
