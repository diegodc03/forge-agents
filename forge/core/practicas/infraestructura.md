# Buenas prácticas: infraestructura y servidor

- IN1. Snapshot o copia del recurso antes de cualquier cambio real, y comprobado que se puede restaurar.
- IN2. Cada cambio tiene plan de reversión escrito antes de ejecutarse.
- IN3. Inventario actualizado tras el cambio (`docs/inventario.md`).
- IN4. Servicios con límites de recursos definidos (RAM, CPU, disco) acordes al servidor.
- IN5. Actualizaciones con versión fijada y notas de cambios leídas para saltos de versión mayor.
- IN6. Copias de seguridad automáticas, con al menos una fuera del propio servidor, y restauración probada.
- IN7. Credenciales con permisos mínimos y una por servicio; ninguna compartida entre servicios.
- IN8. Puertos expuestos los mínimos; nada abierto a internet sin ADR.
- IN9. Configuración como código o documentada paso a paso para poder reconstruir.
- IN10. Monitorización mínima: saber si un servicio está caído y si el disco se llena.
