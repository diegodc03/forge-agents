# Buenas prácticas: pruebas

Lista de comprobación para test-engineer y reviewer. Cada punto se marca como cumple, no cumple o no aplica, con evidencia.

- PR1. Cada criterio de aceptación tiene al menos una prueba que falla si el criterio no se cumple.
- PR2. Las pruebas comprueban resultados, no solo que el código se ejecuta sin excepción.
- PR3. Hay casos de límite: vacío, nulo, máximo, duplicado, formato incorrecto.
- PR4. Hay casos de error: qué pasa cuando falla una dependencia (red, base de datos, servicio externo).
- PR5. Las pruebas son deterministas: sin dependencia de la hora real, el orden de ejecución o la red externa.
- PR6. Cada prueba prueba una cosa y su nombre dice cuál.
- PR7. No se ha desactivado, borrado ni relajado ninguna prueba para que algo pase.
- PR8. Los dobles de prueba (mocks) no sustituyen justo lo que se quiere probar.
- PR9. Las pruebas de integración usan datos y esquema reales del proyecto (por ejemplo, con contenedores), no una base de datos distinta a la de producción sin motivo.
- PR10. El comando para ejecutar las pruebas está documentado y se ha ejecutado de verdad en esta tarea.
- PR11. Si hay interfaz web, cada flujo crítico de la spec tiene una prueba E2E ejecutable por comando, con localizadores accesibles y sin esperas fijas.
