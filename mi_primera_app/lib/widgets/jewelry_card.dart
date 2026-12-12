import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/jewelry_response.dart';
import '../providers/jewelry_provider.dart';
import '../providers/cart_provider.dart';

class JewelryCard extends StatelessWidget {
  final Jewelry jewelry;

  const JewelryCard({
    super.key,
    required this.jewelry,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              jewelry.image,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (c, e, s) =>
                  const Icon(Icons.image, size: 60),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jewelry.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  jewelry.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '\$${jewelry.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Editar precio',
                      icon: const Icon(Icons.edit, size: 18),
                      onPressed: () async {
                        final ctrl = TextEditingController(
                          text: jewelry.price.toString(),
                        );

                        await showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Actualizar precio'),
                            content: TextField(
                              controller: ctrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: const InputDecoration(
                                prefixText: '\$ ',
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Cancelar'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  final p = double.tryParse(ctrl.text);

                                  if (p == null || !p.isFinite || p < 0) {
                                    return;
                                  }

                                  context
                                      .read<JewelryProvider>()
                                      .updatePrice(jewelry.id, p);

                                  Navigator.pop(ctx);
                                },
                                child: const Text('Guardar'),
                              ),
                            ],
                          ),
                        );

                        ctrl.dispose();
                      },
                    ),
                    IconButton(
                      tooltip: 'Agregar al carrito',
                      icon: const Icon(
                        Icons.add_shopping_cart,
                        color: Colors.amber,
                        size: 22,
                      ),
                      onPressed: () {
                        context
                            .read<CartProvider>()
                            .addToCart(jewelry);

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              '${jewelry.name} agregado al carrito',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
