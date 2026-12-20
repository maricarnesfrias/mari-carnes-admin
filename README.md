# Mari · Administración v9.2.3

Actualización construida sobre la versión 9.2 conectada a Supabase. Conserva la configuración y la base de datos existente.

## Actualizar una instalación existente

1. Descarga primero una copia desde **Copias de seguridad → Descargar copia**.
2. Reemplaza únicamente `index.html` en el repositorio de GitHub por el archivo incluido aquí y confirma los cambios.
3. Espera a que GitHub Pages publique el cambio y actualiza la plataforma con `Ctrl + F5`.
4. Inicia sesión con la misma cuenta de Supabase y revisa Pedidos, Clientes, Consolidado y comprobantes.

**No vuelvas a ejecutar `supabase.sql`, no borres el proyecto de Supabase y no importes nuevamente los pedidos.** Esta actualización no requiere cambios en la base de datos ni una nueva importación.

## Cambios de esta versión

- En el formulario de pedidos puedes seleccionar un cliente existente; su nombre y teléfono se completan automáticamente. También puedes escribir los datos de un cliente nuevo.
- El directorio de Clientes muestra únicamente nombre y teléfono; el CSV para Excel exporta esos mismos dos campos.
- El valor del total del pedido se destaca un poco más en el comprobante.
- Se añade al final del comprobante el texto de condiciones sobre la cotización y el anticipo del 50%.
- Se reduce ligeramente el tamaño del texto de la navegación lateral, conservando los iconos y su disposición.
- Renovación visual de tarjetas, tablas, listas, controles, botones y estados con superficies claras, tonos suaves de Mari e iconografía SVG.
- Los iconos de navegación lateral se mantienen sin cambios.

## Seguridad

La aplicación conserva la autenticación y el almacenamiento privado de Supabase ya configurados. Nunca publiques `service_role`, claves `sb_secret_` ni contraseñas. No subas copias JSON con pedidos, clientes, costos o recetas a GitHub.
