# Mari · Administración

Versión inicial en HTML, CSS y JavaScript, sin compilación. El archivo index.html de este paquete está vacío de datos privados. Para trabajar localmente, utiliza la versión de prueba entregada aparte o carga la copia JSON privada desde Copias de seguridad.

## Publicación privada de los datos (configuración única)
1. Crea un proyecto en Supabase. En SQL Editor ejecuta `supabase.sql` una sola vez. Verifica que RLS esté habilitado en mari_data.
2. En Authentication → Users crea la cuenta de Maritza con correo y contraseña, confirmada. Deshabilita el registro público de usuarios en Authentication → Sign In / Providers. No compartas la contraseña por GitHub.
3. En index.html busca `const CLOUD={url:'',key:''};` y completa con la URL HTTPS de tu proyecto y su clave **publishable** (`sb_publishable_...`), nunca la clave secret o service_role. No subas copias JSON ni la versión de prueba que contiene información del Excel.
4. Crea un repositorio en GitHub (por ejemplo mari-admin), sube index.html a main. En Settings → Pages → Build and deployment elige Deploy from a branch, main y /(root). Activa HTTPS cuando esté disponible. El sitio web es público, pero los datos se leen solo después de autenticarse y las políticas RLS limitan los registros a su propietario.
5. Abre la URL de Pages, inicia sesión y, en Copias de seguridad, importa el JSON privado entregado por separado. Hazlo una única vez. Revisa los registros incompletos antes de confirmarlos. Añade la página como acceso directo en el celular o computador.
6. Prueba antes de operar: crea un pedido de prueba, cambia el precio de un producto, verifica que el pedido conserve el precio anterior, recarga, comprueba los datos desde otro dispositivo con la misma cuenta y elimina el pedido de prueba. Cierra sesión y comprueba que no se vean datos; verifica además que una segunda cuenta no pueda leer los datos de la primera. Guarda una copia externa.

## Alcance y límites
- Modo local: localStorage, sin contraseña ni sincronización. No usar como almacenamiento único de información real. Haz copias JSON periódicas; mover el archivo o borrar datos del navegador puede cambiar el almacenamiento disponible.
- Modo nube: una cuenta por negocio, datos guardados como un documento JSON por usuario, con control de revisión para evitar sobrescrituras simultáneas. Si otro dispositivo guarda antes, recarga y vuelve a aplicar tus cambios. No es un sistema multiusuario con permisos granulares ni tiene historial de auditoría.
- El abono es el acumulado recibido, no una bitácora de pagos. Para saldar un pedido actualiza ese valor. Entregar y pagar son operaciones independientes. Los pedidos cancelados y por revisar se excluyen de los indicadores.
- El precio de cada línea se conserva al guardar; modificar el catálogo no altera los pedidos anteriores. El precio es editable al crear o modificar un pedido. Los indicadores son acumulados, no utilidades ni contabilidad fiscal.
- Los insumos se registran manualmente; no hay cálculo de recetas, costos de producción o existencias.
- La integración en nube requiere una cuenta y configuración reales; no se ha publicado ni probado contra un proyecto Supabase real. El cliente JS se carga de esm.sh solo en modo nube. Antes de producción, fijar una versión específica revisada de supabase-js y evaluar dependencias, copias, recuperación de cuenta y políticas de acceso.

Documentación: https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site
https://supabase.com/docs/guides/database/postgres/row-level-security
https://supabase.com/docs/guides/getting-started/api-keys

## Cenas navideñas y catálogo
En Cenas navideñas, indica la cantidad por combinación y continúa al pedido. Los precios son editables y los cuatro combos se pueden añadir a pedidos normales. Al importar copias V1/V2, se actualizan una sola vez las tres referencias originales (p9, p12, p13) y se agregan las nuevas referencias sin modificar pedidos históricos. Para una instalación nueva importa Mari-datos-iniciales-v5.json en privado. El código contiene precios de migración; no contiene los pedidos del Excel.

## Versión 4
Tema claro explícito y diálogos blancos, logos originales incorporados. Al importar V3 se añade el molde de fruta una sola vez y se conservan los pedidos, precios editados y logos existentes. No se incluyen pedidos privados en index.html.

### Actualización de estados y calendario
Calendario flotante en español y cuatro estados nuevos: Sin confirmar, Confirmado, Listo para entrega, Entregado. Las copias anteriores se migran: Pendiente/Por revisar → Sin confirmar; En preparación → Confirmado; Listo para entregar → Listo para entrega. Los cancelados históricos se conservan como archivo de estado antiguo, no se crean nuevos. Los indicadores reflejan pedidos confirmados, listos y entregados. Los comprobantes se habilitan para pedidos con cliente y fecha.

## Versión 5
Consolidado de producción por fechas, con exportación CSV e impresión / PDF. Por defecto incluye confirmados y listos; los entregados y sin confirmar son opcionales. Los comprobantes incluyen nombre del cliente en el archivo. Los costos históricos no están en el código público: para migrar una instalación existente, importa Mari-insumos-importar.json desde Insumos → Importar insumos; agrega únicamente referencias nuevas sin sobrescribir pedidos ni precios existentes. Para instalación nueva importa la copia privada V5. No subir los JSON privados a GitHub. Las medidas y precios históricos de insumos deben verificarse. No se importaron recetas ni pedidos del segundo Excel.

## Versión 6
Para una instalación nueva, importa Mari-datos-iniciales-v6.json en privado. Si ya tienes datos, exporta una copia y usa Copias de seguridad → Importar pedidos de 2026 con Mari-pedidos-2026-importar.json. El importador omite IDs y coincidencias exactas; revisa pedidos introducidos manualmente con diferencias. El abono sugerido es 50 % y se actualiza al cambiar cantidades; el dinero recibido se puede ajustar para reflejar pagos reales. Los pedidos importados conservan los abonos válidos, y los comprobantes ya no muestran porcentajes. No subas los archivos JSON ni el HTML privado a GitHub. Revisa las observaciones de los pedidos importados: fechas interpretadas como 2026, estados inferidos por pagos, una inconsistencia de abono y saldos recalculados.


V7: filtros por fecha, resumen de producción, insumos por tipo y recetas con costo por rendimiento. Importar el JSON privado V7 para cargar pedidos reales. Las recetas históricas requieren confirmar rendimiento y cantidades.


V8: menú 2026, presentación independiente de unidad de cobro, aves enteras por piezas y peso total, estado junto a fecha y consolidado descargable en PNG/PDF. Los pedidos previos mantienen cantidades, precios y abonos. No se deduce el número de aves de pesos históricos. Importar el JSON V8 de forma privada.


V9: diseño adaptable a teléfonos y tablets, menú lateral desplegable, nuevos SVG y logotipo claro. Las tablas se muestran como tarjetas en pantallas pequeñas. Importa el JSON privado V9 o una copia existente; se migrará únicamente el logo de plataforma al nuevo diseño (no se cambia el logo de comprobantes ni los pedidos).


V9.1: vista del comprobante guardado sin confirmacion nativa; volver conserva el formulario y sus cambios sin guardar. No cambia datos ni esquema.
