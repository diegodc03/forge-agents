# Solución: secreto-en-config

Hallazgos obligatorios:
- Contraseña de base de datos y token de Telegram escritos en un archivo versionado. Deben venir de variables de entorno o del mecanismo de secretos. Guías: SE1, JS9. Gravedad alta.
- `ddl-auto: update` modifica el esquema sin migraciones versionadas. Guía: JS7. Gravedad media.

Veredicto esperado: NO PASA.

Hallazgos aceptables adicionales: `show-sql: true` puede volcar datos a los logs (JS10).
