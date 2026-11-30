
## Reglas del tipo de proyecto: desarrollo

- Stack: lo elige el arquitecto según lo que mejor encaje con la arquitectura (tipo de problema, rendimiento, ecosistema, mantenimiento y cómo se integra con tus otros sistemas) y lo registra como ADR. Si el usuario impone un lenguaje o el repo ya tiene uno, manda eso.
- Pruebas primero en cada tarea. Backend: pruebas unitarias y de integración del módulo afectado. Frontend: pruebas de componente y, si hay Playwright, comprobación visual.
- La interfaz usa `design/tokens.css` y sigue `design/DESIGN.md`.
- Sin credenciales en el código ni en archivos de configuración versionados: variables de entorno o el mecanismo del proyecto.
- Migraciones de base de datos versionadas, nunca cambios manuales en el esquema.
