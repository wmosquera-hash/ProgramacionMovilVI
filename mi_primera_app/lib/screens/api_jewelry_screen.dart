import 'package:material_ui/material_ui.dart';

import '../models/api_jewelry_model.dart';
import '../services/api_jewelry_service.dart';
import 'api_jewelry_detail_screen.dart';

class ApiJewelryScreen extends StatefulWidget {
  const ApiJewelryScreen({super.key});

  @override
  State<ApiJewelryScreen> createState() => _ApiJewelryScreenState();
}

class _ApiJewelryScreenState extends State<ApiJewelryScreen> {
  final ApiJewelryService _service = ApiJewelryService();

  late Future<List<ApiJewelry>> _products;

  @override
  void initState() {
    super.initState();
    _products = _service.getJewelries();
  }

  void _retry() {
    setState(() {
      _products = _service.getJewelries();
    });
  }

  // Navegación hacia el detalle del producto
  void _openDetail(ApiJewelry product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ApiJewelryDetailScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.amber,
        title: const Text('Catálogo en línea'),
        actions: [
          IconButton(
            onPressed: _retry,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar catálogo',
          ),
        ],
      ),
      body: FutureBuilder<List<ApiJewelry>>(
        future: _products,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.amber),
                  SizedBox(height: 20),
                  Text(
                    'Cargando catálogo en línea...',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            );
          }

          // Estado de error
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, color: Colors.amber, size: 65),
                    const SizedBox(height: 20),
                    const Text(
                      'No se pudo cargar el catálogo',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      snapshot.error.toString().replaceFirst(
                        RegExp(r'^Exception:\s*'),
                        '',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton.icon(
                      onPressed: _retry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final products = snapshot.data ?? [];

          // Catálogo vacío
          if (products.isEmpty) {
            return const Center(
              child: Text(
                'No hay productos disponibles.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          // Catálogo de productos
          return Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Catálogo demostrativo de productos '
                  'obtenidos mediante API REST.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.amber, fontSize: 14),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];

                    return Card(
                      color: const Color(0xFF1C1C1C),
                      margin: const EdgeInsets.only(bottom: 15),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => _openDetail(product),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 100,
                                height: 110,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Image.network(
                                  product.image,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.diamond,
                                      color: Colors.amber,
                                      size: 45,
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      '\$${product.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Colors.amber,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Ver detalles',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.chevron_right,
                                color: Colors.amber,
                                size: 26,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
