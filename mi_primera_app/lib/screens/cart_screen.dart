import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../services/ticket_service.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final customerController = TextEditingController();

  String paymentMethod = 'Efectivo';
  bool processing = false;

  @override
  void dispose() {
    customerController.dispose();
    super.dispose();
  }

  Future<void> cancelPurchase() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancelar compra'),
        content: const Text(
          '¿Desea eliminar todos los productos del carrito?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Volver'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Sí, cancelar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      context.read<CartProvider>().clearCart();
      customerController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Compra cancelada'),
        ),
      );
    }
  }

  Future<void> finishPurchase() async {
    if (processing) return;

    final customer = customerController.text.trim();
    final cart = context.read<CartProvider>();

    if (cart.items.isEmpty) return;

    if (customer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese el nombre del cliente'),
        ),
      );
      return;
    }

    setState(() => processing = true);

    try {
      final total = cart.totalPrice;

      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Confirmar pedido'),
          content: Text(
            'Cliente: $customer\n'
            'Método de pago: $paymentMethod\n'
            'Total: \$${total.toStringAsFixed(2)}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Volver'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Confirmar'),
            ),
          ],
        ),
      );

      if (confirm != true || !mounted) return;

      final date = DateTime.now();
      final ticketNumber =
          date.microsecondsSinceEpoch.toString();

      final bytes = await TicketService.generateTicket(
        customerName: customer,
        paymentMethod: paymentMethod,
        items: cart.items,
        total: total,
        ticketNumber: ticketNumber,
        date: date,
      );

      if (!mounted) return;

      cart.clearCart();
      customerController.clear();

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Text('¡Pedido confirmado!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 65,
              ),
              const SizedBox(height: 12),
              const Text(
                'Su ticket está listo.',
              ),
              Text(
                'Total: \$${total.toStringAsFixed(2)}',
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                icon: const Icon(Icons.print),
                label: const Text('Imprimir ticket'),
                onPressed: () async {
                  try {
                    await TicketService.printTicket(
                      bytes,
                      ticketNumber,
                    );
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'No se pudo imprimir el ticket',
                        ),
                      ),
                    );
                  }
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.share),
                label: const Text('Compartir PDF'),
                onPressed: () async {
                  try {
                    await TicketService.shareTicket(
                      bytes,
                      ticketNumber,
                    );
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'No se pudo compartir el ticket',
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al generar el ticket: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => processing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito de compras'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.amber,
      ),
      body: cart.items.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text('Tu carrito está vacío'),
                  SizedBox(height: 8),
                  Text(
                    'Total: \$0.00',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                ...cart.items.map(
                  (item) => Card(
                    child: ListTile(
                      leading: Image.asset(
                        item.jewelry.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) =>
                            const Icon(Icons.image),
                      ),
                      title: Text(item.jewelry.name),
                      subtitle: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Subtotal: \$${item.subtotal.toStringAsFixed(2)}',
                          ),
                          Wrap(
                            crossAxisAlignment:
                                WrapCrossAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: processing
                                    ? null
                                    : () => cart.decreaseQuantity(
                                          item.jewelry.id,
                                        ),
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: processing
                                    ? null
                                    : () => cart.increaseQuantity(
                                          item.jewelry.id,
                                        ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                        onPressed: processing
                            ? null
                            : () => cart.removeItem(
                                  item.jewelry.id,
                                ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: customerController,
                  enabled: !processing,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del cliente',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Método de pago',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      avatar: const Icon(Icons.payments),
                      label: const Text('Efectivo'),
                      selected: paymentMethod == 'Efectivo',
                      onSelected: processing
                          ? null
                          : (_) {
                              setState(() {
                                paymentMethod = 'Efectivo';
                              });
                            },
                    ),
                    ChoiceChip(
                      avatar: const Icon(Icons.credit_card),
                      label: const Text('Tarjeta'),
                      selected: paymentMethod == 'Tarjeta',
                      onSelected: processing
                          ? null
                          : (_) {
                              setState(() {
                                paymentMethod = 'Tarjeta';
                              });
                            },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'TOTAL:',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        '\$${cart.totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.amber,
                    padding: const EdgeInsets.all(15),
                  ),
                  icon: const Icon(Icons.receipt_long),
                  label: Text(
                    processing
                        ? 'Procesando...'
                        : 'Finalizar compra',
                  ),
                  onPressed:
                      processing ? null : finishPurchase,
                ),

                const SizedBox(height: 10),

                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    padding: const EdgeInsets.all(15),
                  ),
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancelar compra'),
                  onPressed:
                      processing ? null : cancelPurchase,
                ),

                const SizedBox(height: 20),
              ],
            ),
    );
  }
}