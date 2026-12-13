💎 VIRTUOSA — Elegancia en cada detalle
Aplicación móvil desarrollada con Flutter y Dart para una tienda de joyas. Integra un catálogo local, consultas a una API REST, reservas VIP, carrito de compras, generación de tickets PDF y administración de ventas a crédito.
1. Información académica
    • Universidad: ECOTEC
    • Autor: Walter Mosquera Perlaza
    • GitHub: wmosquera-hash
    • Asignatura: Programación para Dispositivos Móviles (Programación IV)
    • Docente: Gregorio Cruz Gonzabay
    • Proyecto: Actividad integradora
    • Colaborador identificado: robsuarezes-del
2. Objetivo
Desarrollar una aplicación que facilite la consulta de joyas, la organización de pedidos y citas VIP, y el registro local de ventas a crédito, aplicando navegación, consumo de servicios REST, gestión de estado y persistencia de datos.
3. Capturas de pantalla

![Catálogo principal](https://github.com/user-attachments/assets/5766924a-b946-4fcb-8078-0bd6ec391b71)

catalogo
Buscador de joyas

<img width="479" height="613" alt="image" src="https://github.com/user-attachments/assets/b7f1712a-57c0-442d-bdd2-21ea7fe32446" />


busqueda
<img width="479" height="613" alt="image" src="https://github.com/user-attachments/assets/bbfbbf46-d1fb-431b-adf7-88e654c875ca" />


sin resultados

Catálogo en línea y consumo de API REST

<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/a8d566b3-b447-47ec-a1c7-f63f1272fec8" />


api
Detalle del producto

<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/8789656f-f650-4254-bff5-1be31552fb9d" />


detalle http200
Estados de carga, error y reintento

<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/d4802227-5d00-4f88-8bb0-a1dee3933818" />

error reintento
<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/637baa6a-56e1-4849-bdd0-9603e6647477" />
recuperacion

Carrito de compras

<img width="479" height="613" alt="image" src="https://github.com/user-attachments/assets/7fa5d241-cc4b-4bd0-b783-af98b3b867a0" />

carrito
Ticket PDF
La generación del ticket PDF se describe en la sección de funcionalidades.
Reserva de citas VIP
<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/b0ec3412-1b82-41e2-bbc6-751d9d9cd01c" />

reserva
<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/6f0f6981-ad7b-4857-865d-ca52dfad7527" />

confirmacion

Validación del formulario

<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/3966d8cb-3af3-4c9d-b41e-da13decbbb05" />

nombre vacio
<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/cedf2037-35a3-45c8-8443-50edb2113e58" />

nombre corto
<img width="1032" height="613" alt="image" src="https://github.com/user-attachments/assets/8dfedb6f-d27d-431d-a7aa-c2f7173f6d75" />

fecha hora
Administración privada y ventas a crédito

<img width="479" height="613" alt="image" src="https://github.com/user-attachments/assets/cd3ca146-95bb-4b85-aee4-8d29e439fcbb" />


credito
4. Funcionalidades
    • Catálogo local con fotografías y categorías Oro, Plata, Oro Blanco y Oro Goldfield.
    • Búsqueda por nombre o descripción y filtrado por categoría.
    • Edición de precios del catálogo local.
    • Catálogo en línea independiente mediante Fake Store API.
    • Navegación hacia el detalle de productos externos.
    • Carrito con modificación de cantidades, eliminación de productos y cálculo del total.
    • Confirmación y cancelación de pedidos.
    • Selección de efectivo o tarjeta como modalidad declarada de pago, sin pasarela bancaria.
    • Generación de tickets PDF con código de barras para retiro.
    • Reserva VIP con nombre, categoría, fecha y hora.
    • Validación mediante Form y TextFormField: nombre obligatorio y mínimo de tres caracteres; comprobación adicional de fecha y hora.
    • Persistencia local de citas y registros de crédito.
    • Acceso administrativo mediante PIN de seis dígitos configurado localmente.
    • Registro de ventas a crédito, total pendiente y límite de 40 registros.
    
5. Tecnologías y dependencias
Tecnología	Aplicación
Flutter y Dart	Desarrollo de la aplicación
Material UI	Interfaz gráfica
Provider	Gestión del estado
http	Peticiones REST
shared_preferences	Persistencia local
flutter_secure_storage	Almacenamiento local del PIN
pdf y printing	Generación y presentación de tickets
Git y GitHub	Control de versiones y colaboración

7. Consumo de API REST
El catálogo externo utiliza el servicio de demostración Fake Store API:
https://fakestoreapi.com/products/category/jewelery
La consulta se realiza de manera asíncrona mediante HTTP. Los datos JSON se convierten en objetos del modelo de productos externos y se presentan en una pantalla independiente del inventario local. El usuario puede acceder al detalle de cada producto.
Durante las pruebas en Chrome DevTools se obtuvo una respuesta HTTP 200. El catálogo externo es demostrativo y no representa inventario real de VIRTUOSA.

9. Arquitectura
mi_primera_app/
├── assets/
│   ├── data/
│   └── images/
├── lib/
│   ├── models/
│   ├── providers/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   └── main.dart
├── test/
└── pubspec.yaml
La separación de modelos, servicios, pantallas, proveedores y componentes facilita el mantenimiento del proyecto.
10. Instalación y ejecución
Requisitos: Flutter SDK, Git, Chrome para pruebas web y Android SDK para compilar la aplicación Android.
git clone https://github.com/wmosquera-hash/ProgramacionMovilVI.git
cd ProgramacionMovilVI/mi_primera_app
flutter pub get
flutter analyze
flutter run -d chrome
Para generar el APK:
flutter build apk --release
Archivo generado: build/app/outputs/flutter-apk/app-release.apk.

11. Investigación: gestión del estado con Provider
Problema
Compartir información del carrito, catálogo y citas entre diferentes pantallas sin transmitir manualmente el estado a través de todos los componentes.
Solución
Provider permite centralizar el estado mediante proveedores y actualizar los componentes que dependen de él. En VIRTUOSA se utiliza para el catálogo, carrito, citas y ventas a crédito.
Ejemplo del acceso al estado del carrito mediante Consumer:
Consumer<CartProvider>(
  builder: (context, cart, child) {
    return Text('${cart.totalItems}');
  },
)
Este ejemplo simplificado representa cómo la interfaz consulta la cantidad de productos del carrito y se actualiza cuando el proveedor notifica cambios. La gestión del estado no sustituye el almacenamiento persistente.
Dificultades y aprendizajes
Se trabajó en la integración de proveedores, la navegación, el ciclo de vida de los controladores de texto y la compatibilidad de los componentes de interfaz. Se utilizó flutter analyze para detectar problemas y se realizaron pruebas funcionales en Chrome y Android.
Referencias técnicas
    • Flutter: gestión sencilla del estado
    • Provider: documentación del paquete
    • Flutter: consumo de datos de Internet
    • Fake Store API
    • Git: documentación sobre merge
    
13. Integración y trabajo colaborativo
Aporte recibido
El colaborador robsuarezes-del incorporó un buscador al catálogo de joyas, permitiendo localizar productos por nombre o descripción.
    • Commit funcional: 4019f9f.
    • Pull request recibido: PR #1.
    • Commit de integración del PR: ce41734.
La funcionalidad fue comprobada mediante búsquedas con resultados y búsquedas sin coincidencias.
Participación en el repositorio del docente
El 7 de diciembre de 2026, wmosquera-hash realizó una intervención denominada «Prueba de clon» en el repositorio del docente.
    • Archivo: app_ecotec/lib/widgets/menu_drawer.dart.
    • Cambio: modificación del mensaje de depuración asociado al botón Perfil.
    • Commit 5b6f1e3.

Cambio en el repositorio docente:
<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/f45db78a-3cd5-4bc1-8bae-bfaf4142b4f0" />

Esta intervención evidencia una práctica de colaboración y control de versiones. No se presenta como un pull request funcional o de calidad de un compañero, puesto que esa evidencia no está confirmada.
No se realizaron otras intervenciones de compañeros.
11. Resolución de conflictos de Git
Durante la integración del catálogo REST con el buscador recibido se produjo un conflicto en lib/screens/jewelry_screen.dart, debido a modificaciones concurrentes sobre el mismo archivo.
Se creó una rama de respaldo denominada respaldo-api-rest, se integraron manualmente ambas funcionalidades y se ejecutó flutter analyze, obteniendo el resultado No issues found!. Posteriormente se realizaron pruebas funcionales y se completó la integración.
    • Commit del catálogo REST: 3ba37b5.
    • Commit de resolución: 9b9a4ba.
En el punto de control posterior a la integración, Git registró 18 commits totales: 16 atribuidos a wmosquera-hash y 2 a robsuarezes-del, incluyendo un commit de merge. Este conteo incluye el historial previo del repositorio.

Conflicto de integración
<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/73d6e9fc-654c-4ba0-893e-6625903922b0" />

Historial de integración
<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/63d16915-1f4c-433c-a13f-fb1cb4f28672" />

12. Pruebas y limitaciones
Se verificaron el buscador, la respuesta exitosa de la API, el detalle de productos, el carrito y las validaciones del formulario VIP. Se comprobó la confirmación de una reserva válida. Las capturas documentan las pruebas realizadas.
El sistema utiliza almacenamiento local, no sincronización entre dispositivos. El PIN protege el acceso local, pero no constituye autenticación centralizada. Los pagos no se procesan electrónicamente. El catálogo REST depende de un servicio externo de demostración.
13. Declaración de uso de inteligencia artificial
Se utilizó ChatGPT como apoyo para comprender conceptos, desarrollar y adaptar fragmentos de código, diagnosticar errores, orientar pruebas y organizar la documentación del proyecto. El autor realizó las pruebas y la integración en su entorno de desarrollo.
La declaración detallada, con los ejemplos de instrucciones utilizadas, las modificaciones realizadas y la firma del autor, se incorporará al informe académico final.
14. Enlaces de entrega
    • Repositorio público de VIRTUOSA
    • Pull request recibido #1
    • Repositorio del docente
    • APK actualizado en GitHub Releases: publicado oficialmente en la versión v1.0.0.

VIRTUOSA — Elegancia en cada detalle
Walter Mosquera Perlaza · Universidad ECOTEC · 2026

## Descarga de la aplicación VIRTUOSA

**Versión oficial:** v1.0.0

**Plataforma:** Android

**Tamaño del APK:** 52.8 MB

La aplicación fue compilada, instalada y probada satisfactoriamente en un dispositivo Android Redmi.

- [Lanzamiento oficial VIRTUOSA v1.0.0](https://github.com/wmosquera-hash/ProgramacionMovilVI/releases/tag/v1.0.0)
- [Descargar APK de VIRTUOSA](https://github.com/wmosquera-hash/ProgramacionMovilVI/releases/download/v1.0.0/app-release.apk)


