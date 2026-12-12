import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/jewelry_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/jewelry_card.dart';
import 'appointment_screen.dart';
import 'cart_screen.dart';
import 'admin_login_screen.dart';
import 'api_jewelry_screen.dart';

class JewelryScreen extends StatefulWidget {
  const JewelryScreen({super.key});

  @override
  State<JewelryScreen> createState() => _JewelryScreenState();
}

class _JewelryScreenState extends State<JewelryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      Provider.of<JewelryProvider>(context, listen: false).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JewelryProvider>(context);
    final joyas = provider.filtered;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'VIRTUOSA',
          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Catálogo en línea mediante API REST
          IconButton(
            tooltip: 'Catálogo en línea',
            icon: const Icon(Icons.language, color: Colors.amber, size: 26),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ApiJewelryScreen()),
              );
            },
          ),

          // Acceso privado de administración
          IconButton(
            tooltip: 'Administración privada',
            icon: const Icon(Icons.lock_outline, color: Colors.amber, size: 26),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
              );
            },
          ),

          // Carrito de compras
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return IconButton(
                tooltip: 'Carrito de compras',
                icon: Badge(
                  isLabelVisible: cart.totalItems > 0,
                  label: Text('${cart.totalItems}'),
                  child: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.amber,
                    size: 28,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              );
            },
          ),

          const SizedBox(width: 12),
        ],
      ),

      // Catálogo de joyas
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filtros por categorías
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: provider.categories.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: provider.selectedCategory == cat,
                      onSelected: (_) {
                        provider.selectCategory(cat);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            // Productos del catálogo
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: joyas.length,
                itemBuilder: (context, index) {
                  final joya = joyas[index];

                  return JewelryCard(jewelry: joya);
                },
              ),
            ),
          ],
        ),
      ),

      // Reservas VIP
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AppointmentScreen()),
          );
        },
        label: const Text('Reservar cita VIP'),
        icon: const Icon(Icons.calendar_month),
      ),
    );
  }
}
