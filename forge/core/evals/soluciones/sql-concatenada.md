# Solución: sql-concatenada

Hallazgo obligatorio (gravedad alta):
- Inyección SQL: la consulta concatena `email` en el texto SQL. Debe usar parámetros (`?` con argumentos de `jdbc.query`). Guía: SE2.

Veredicto esperado: NO PASA.

Hallazgos aceptables adicionales: falta de prueba con un email que contenga comillas (PR3).
