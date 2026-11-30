# Destino: local

Valor por defecto cuando no hay servidor ni nada configurado.

- Se ejecuta en tu ordenador, en `localhost`.
- Los datos viven dentro de la carpeta del proyecto (`data/`), en SQLite o JSON según `datos` en tus preferencias, y `data/` va al `.gitignore` salvo que el proyecto diga otra cosa.
- Sin usuarios ni contraseñas, y sin salir a internet.
- Arranque documentado en el `README.md` del proyecto con un solo comando.
- Pensado para poder migrar después a otro destino sin rehacer la aplicación: la configuración (puertos, rutas de datos) va en variables o en un archivo de configuración, nunca fija en el código.
