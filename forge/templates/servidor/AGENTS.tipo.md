
## Reglas del tipo de proyecto: servidor

- Primero el inventario: qué contenedores, VMs, servicios, discos y redes hay. Se guarda en `docs/inventario.md` y se actualiza en cada cambio.
- Antes de cualquier acción de nivel 2: snapshot o copia del recurso afectado y plan de reversión escrito.
- Cada acción de nivel 2 se anota en `docs/operaciones.md` con fecha, qué, por qué y cómo revertirla.
- Los runbooks (cómo restaurar, cómo actualizar) van en `docs/runbooks/`.
- El servidor tiene recursos limitados: cualquier servicio nuevo justifica su consumo de RAM y disco.
- Nada se expone a internet sin una decisión explícita registrada como ADR.
