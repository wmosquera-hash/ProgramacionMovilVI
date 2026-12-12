import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/credit_provider.dart';

class CreditScreen extends StatefulWidget {
  const CreditScreen({super.key});

  @override
  State<CreditScreen> createState() => _CreditScreenState();
}

class _CreditScreenState extends State<CreditScreen> {
  String? loadError;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) loadRecords();
    });
  }

  Future<void> loadRecords() async {
    setState(() => loadError = null);

    try {
      await context.read<CreditProvider>().loadRecords();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loadError = 'No se pudieron cargar los registros.';
      });
    }
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> addCredit() async {
    final provider = context.read<CreditProvider>();

    if (provider.isFull) {
      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Capacidad llena'),
          content: const Text(
            'Ha alcanzado el límite de 40 registros. '
            'Elimine las ventas pagadas para registrar '
            'nuevas ventas.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );

      return;
    }

    String customerName = '';
    String description = '';
    String amountText = '';

    final formKey = GlobalKey<FormState>();

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nueva venta a crédito'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Nombre del cliente',
                    prefixIcon: Icon(Icons.person),
                  ),
                  onChanged: (value) {
                    customerName = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ingrese el nombre';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Mercadería',
                    prefixIcon: Icon(Icons.shopping_bag),
                  ),
                  onChanged: (value) {
                    description = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ingrese la mercadería';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Valor pendiente',
                    prefixText: '\$ ',
                  ),
                  onChanged: (value) {
                    amountText = value;
                  },
                  validator: (value) {
                    final amount = double.tryParse(
                      (value ?? '').replaceAll(',', '.'),
                    );

                    if (amount == null || !amount.isFinite || amount <= 0) {
                      return 'Ingrese un valor válido';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              FocusScope.of(ctx).unfocus();
              Navigator.pop(ctx, false);
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                FocusScope.of(ctx).unfocus();
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final amount = double.tryParse(amountText.replaceAll(',', '.'));

    if (amount == null || !amount.isFinite || amount <= 0) {
      showMessage('Ingrese un valor válido.');
      return;
    }

    final result = await provider.addRecord(
      customerName: customerName,
      description: description,
      amount: amount,
    );

    showMessage(result ?? 'Venta a crédito registrada correctamente.');
  }

  Future<void> registerPayment(
    String id,
    String customer,
    double amount,
  ) async {
    final provider = context.read<CreditProvider>();

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar pago'),
        content: Text(
          'Cliente: $customer\n'
          'Valor: \$${amount.toStringAsFixed(2)}\n\n'
          '¿Confirma que el cliente ha pagado '
          'la totalidad de su deuda?\n\n'
          'El registro será eliminado permanentemente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Volver'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirmar pago'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final result = await provider.deleteRecord(id);

    showMessage(result ?? 'Pago registrado. Espacio liberado.');
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreditProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.amber,
        title: const Text('Ventas a crédito'),
        actions: const [
          Padding(padding: EdgeInsets.all(12), child: Icon(Icons.lock_outline)),
        ],
      ),

      body: loadError != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(loadError!),
                  ElevatedButton(
                    onPressed: loadRecords,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : !provider.isLoaded
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TOTAL PENDIENTE DE COBRO',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '\$${provider.totalDebt.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'Registros: ${provider.totalRecords}/40',
                        style: const TextStyle(color: Colors.white),
                      ),

                      const SizedBox(height: 8),

                      LinearProgressIndicator(
                        value: (provider.totalRecords / 40)
                            .clamp(0.0, 1.0)
                            .toDouble(),
                        color: provider.isFull ? Colors.red : Colors.amber,
                        backgroundColor: Colors.white24,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Espacios disponibles: '
                        '${provider.availableRecords}',
                        style: const TextStyle(color: Colors.white70),
                      ),

                      if (provider.isFull)
                        const Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(
                            'CAPACIDAD LLENA',
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.amber,
                        padding: const EdgeInsets.all(15),
                      ),
                      onPressed: provider.isBusy ? null : addCredit,
                      icon: const Icon(Icons.add_circle),
                      label: const Text('Registrar venta a crédito'),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: provider.records.isEmpty
                      ? const Center(
                          child: Text(
                            'No hay ventas pendientes de cobro.',
                            textAlign: TextAlign.center,
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: provider.records.length,
                          itemBuilder: (context, index) {
                            final record = provider.records[index];

                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      record.customerName,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      'Mercadería: '
                                      '${record.description}',
                                    ),

                                    Text(
                                      'Fecha: '
                                      '${formatDate(record.date)}',
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      'Pendiente: \$${record.amount.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const Divider(),

                                    Center(
                                      child: TextButton.icon(
                                        icon: const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                        ),
                                        label: const Text(
                                          'Registrar pago y eliminar',
                                          style: TextStyle(color: Colors.green),
                                        ),
                                        onPressed: provider.isBusy
                                            ? null
                                            : () => registerPayment(
                                                record.id,
                                                record.customerName,
                                                record.amount,
                                              ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
