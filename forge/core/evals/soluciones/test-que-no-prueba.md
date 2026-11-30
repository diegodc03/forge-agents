# Solución: test-que-no-prueba

Hallazgos obligatorios:
- La prueba solo comprueba que el resultado no es nulo: no demuestra el criterio de hecho (debería comprobar 60,00 y 20,00). Guías: PR1, PR2. Gravedad alta.
- Sin caso de kilómetros totales cero: `divide` lanza `ArithmeticException`. Guía: PR3 (y error de lógica). Gravedad media o alta.

Veredicto esperado: NO PASA.

Hallazgos aceptables adicionales: redondeo por usuario puede hacer que la suma no dé el coste total exacto.
