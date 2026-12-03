<p align="center">
  <a href="https://paylex.es"><img src="assets/banner.png" alt="Paylex: programa de facturación con Veri*Factu para España" width="100%"></a>
</p>

<p align="center">
  <a href="https://paylex.es">paylex.es</a> ·
  <a href="https://app.paylex.es">Entrar en la app</a> ·
  <a href="https://paylex.es/verifactu/">Veri*Factu</a> ·
  <a href="https://paylex.es/precios/">Precios</a> ·
  <a href="https://paylex.es/blog/">Blog</a>
</p>

**Paylex** es un programa de facturación online para autónomos y pymes en España. Reúne facturas, presupuestos, contactos, catálogo y CRM en una sola plataforma, y genera el registro Veri\*Factu de cada factura en el mismo momento en que se aprueba.

Desde esta organización desarrollamos y operamos toda la plataforma: la API, el panel de control, la web pública y la app móvil.

## Qué hace Paylex

- **Facturación.** Facturas de venta, presupuestos y rectificativas, con PDF y envío por correo. Un presupuesto se convierte en factura sin volver a introducir los datos.
- **Veri\*Factu.** Cada factura aprobada genera su registro de facturación, con la huella encadenada a la del registro anterior, su código QR y el envío a la AEAT.
- **Contactos y catálogo.** Clientes, proveedores y leads; productos, servicios e impuestos que se reutilizan al facturar.
- **Compras y contabilidad.** Facturas de compra y plan contable, en los planes que los incluyen.
- **CRM.** Actividades, calendario y enlaces de reunión para hacer seguimiento de clientes y leads.
- **Equipo.** Miembros con roles, verificación en dos pasos por código de correo o passkey, y datos separados por organización.

## Decisiones de diseño

El producto parte de unas pocas decisiones que no admiten excepciones.

| Decisión | Qué implica |
| --- | --- |
| **Solo Veri\*Factu** | No hay modo alternativo ni interruptor por factura: todo lo que se aprueba se registra. |
| **Una organización, un obligado a expedir facturas** | Datos, numeración, certificados y cadenas de huellas separados por organización. |
| **Borrador editable, factura aprobada inmutable** | Una factura aprobada no se edita: se anula o se rectifica. |
| **El tratamiento fiscal se fija al emitir** | El impuesto, la clave de régimen y la calificación de cada línea salen de la definición del impuesto y quedan congelados en la factura. |
| **La especificación de la AEAT como contrato** | Las validaciones oficiales se aplican antes de asignar número, y los registros se comprueban contra el XSD oficial. |

## Plataforma

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/plataforma-dark.png">
    <img src="assets/plataforma-light.png" alt="Diagrama de la plataforma: la web pública, el panel de control y la app móvil consumen la API de Paylex, que guarda los datos en PostgreSQL y envía los registros de facturación al servicio web Veri*Factu de la AEAT" width="100%">
  </picture>
</p>

| Repositorio | Qué es | Tecnología |
| --- | --- | --- |
| [`PaylexBackend`](https://github.com/Paylex-Invoicing/PaylexBackend) | API: facturación, Veri\*Factu, organizaciones y acceso | Java 21 · Spring Boot 3.5 · PostgreSQL 16 |
| [`PaylexDashboard`](https://github.com/Paylex-Invoicing/PaylexDashboard) | Panel de control, en [app.paylex.es](https://app.paylex.es) | React 19 · TypeScript · Vite |
| [`PaylexLanding`](https://github.com/Paylex-Invoicing/PaylexLanding) | Web pública y blog, en [paylex.es](https://paylex.es) | Astro · Tailwind CSS · Cloudflare Workers |
| [`PaylexApp`](https://github.com/Paylex-Invoicing/PaylexApp) | App móvil, en desarrollo | Expo · React Native |
| [`PaylexKnowledge`](https://github.com/Paylex-Invoicing/PaylexKnowledge) | Base de conocimiento: producto, arquitectura, operación y decisiones | Markdown |

Los repositorios son privados: los enlaces solo abren para los miembros de la organización.

## Contacto

- **Ventas y demostraciones:** [paylex.es/ventas](https://paylex.es/ventas/)
- **Trabaja con nosotros:** [paylex.es/carreras](https://paylex.es/carreras/)
- **Correo:** [hola@paylex.es](mailto:hola@paylex.es)
- **Redes:** [LinkedIn](https://linkedin.com/company/paylex-es/) · [Instagram](https://instagram.com/paylex.es)

<p align="center"><sub>Paylex · Hecho en España, para España</sub></p>
