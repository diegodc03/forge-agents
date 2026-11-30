# Buenas prácticas: Java y Spring Boot

- JS1. Inyección por constructor, campos `final`; sin inyección en campos.
- JS2. Controladores finos: la lógica de negocio vive en servicios, no en controladores ni repositorios.
- JS3. DTO en las fronteras de la API; las entidades no se exponen directamente.
- JS4. Validación de entrada con Bean Validation (`@Valid` y anotaciones) en los DTO.
- JS5. Transacciones (`@Transactional`) en la capa de servicio y con el alcance justo.
- JS6. Sin consultas N+1: relaciones perezosas revisadas y consultas con los datos que se necesitan.
- JS7. Migraciones de esquema versionadas (Flyway o Liquibase, lo que use el proyecto).
- JS8. Manejo de errores centralizado (`@ControllerAdvice`) con respuestas coherentes.
- JS9. Configuración externa por perfiles y variables de entorno; nada sensible en `application.yml` versionado.
- JS10. Logs con nivel adecuado y sin datos sensibles.
- JS11. Procesos por lotes (Spring Batch): tamaño de bloque, reintentos y reanudación definidos; idempotencia si se reejecuta.
- JS12. Concurrencia: sin estado mutable compartido en beans singleton.
