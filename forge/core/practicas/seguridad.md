# Buenas prácticas: seguridad

- SE1. Ningún secreto (contraseña, token, clave) en código, configuración versionada, pruebas ni logs.
- SE2. Toda entrada externa se valida. Consultas a base de datos parametrizadas, nunca concatenando texto.
- SE3. Salida hacia HTML escapada; sin `innerHTML` ni equivalentes con datos del usuario.
- SE4. Autenticación y autorización comprobadas en el servidor para cada operación, no solo ocultando botones.
- SE5. Permisos mínimos: cuentas de servicio y tokens con el alcance justo.
- SE6. Errores sin detalles internos hacia el usuario (trazas, consultas, rutas).
- SE7. Dependencias nuevas justificadas, de fuente conocida y con versión fijada.
- SE8. Nada se expone a internet sin decisión registrada (ADR) y sin cifrado en tránsito.
- SE9. Datos personales: solo los necesarios, y se sabe dónde se guardan y cuánto tiempo.
- SE10. Operaciones destructivas con confirmación y forma de revertirlas.
