VIRTUOSA — Elegancia en cada detalle
Aplicación móvil desarrollada con Flutter y Dart para una tienda de joyas. Proyecto académico de la Universidad ECOTEC.

Autor: Walter Mosquera Perlaza
Asignatura: Programación para Dispositivos Móviles (Programación IV)
Docente: Gregorio Cruz Gonzabay
Funcionalidades
- Catálogo con fotografías locales, categorías Oro, Plata, Oro Blanco y Oro Goldfield, y edición de precios.
- Reservas VIP con nombre, categoría, fecha y hora; persistencia local.
- Carrito con cantidades, eliminación, total, confirmación y cancelación de pedidos.
- Selección de efectivo o tarjeta como modalidad de pago declarada (sin pasarela bancaria).
- Ticket PDF con datos del pedido y código de barras para retiro.
- Administración privada mediante PIN de seis dígitos configurado localmente.
- Ventas a crédito: registro de cliente, mercadería, fecha y saldo; total pendiente y límite de 40 registros; eliminación al registrar pago.
- Bloqueo programado de 60 segundos tras cinco intentos incorrectos.
Tecnologías
Flutter 3.50.1, Dart 3.14.0, Material UI, Provider, shared_preferences, flutter_secure_storage, pdf, printing, Git y GitHub. El paquete http está declarado; el catálogo actualmente utiliza JSON local, no una API REST.
Instalación y ejecución
Requisitos: Flutter SDK, Git, Chrome para pruebas web y Android SDK para compilar el APK.
git clone https://github.com/wmosquera-hash/ProgramacionMovilVI.git
cd ProgramacionMovilVI/mi_primera_app
flutter pub get
flutter analyze
flutter run -d chrome --web-port=56721
Para generar el APK:
flutter build apk --release
Salida: build/app/outputs/flutter-apk/app-release.apk.
Arquitectura
mi_primera_app/
├── assets/
│   ├── data/jewelry.json
│   └── images/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   └── main.dart
└── pubspec.yaml
MultiProvider registra JewelryProvider, AppointmentProvider, CartProvider y CreditProvider. TicketService genera el PDF. CreditRecord representa las ventas pendientes.
Uso
1. Explore el catálogo y filtre por categoría.
2. Agregue productos al carrito, revise cantidades y confirme o cancele el pedido.
3. Seleccione la modalidad de pago y genere el ticket de retiro.
4. Para reservar una cita VIP, complete el formulario correspondiente.
5. Para administrar créditos, presione el candado, configure un PIN en el primer acceso e ingrese. Registre ventas y confirme los pagos para eliminar las deudas correspondientes.
Pruebas y estado al 11 de diciembre de 2026
Prueba	Estado
Análisis estático	No issues found
Catálogo y reservas VIP	Probados en Chrome
Carrito, cancelación y PDF	Probados en Chrome
Acceso privado y registro de crédito	Probados en Chrome
Recuperación de registros locales	Observada
Rechazo de PIN incorrecto	Primer intento comprobado
Bloqueo completo, límite de 40 y eliminación por pago	Pendientes de verificación
APK e instalación Android	Versión anterior instalada; versión actual pendiente


Seguridad y limitaciones
Los datos son locales al dispositivo o al origen web; no existe sincronización remota. El PIN no debe incluirse en el repositorio ni en capturas. El acceso local no sustituye una autenticación de servidor y no se ha implementado recuperación de PIN. No hay procesamiento bancario, facturación tributaria ni validación física del código de barras. No publicar datos reales de clientes ni archivos de diagnóstico. La integración REST y las evidencias de colaboración académica permanecen pendientes.
Repositorio
https://github.com/wmosquera-hash/ProgramacionMovilVI

