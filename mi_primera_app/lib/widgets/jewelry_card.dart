import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/jewelry_response.dart';
import '../providers/jewelry_provider.dart';

class JewelryCard extends StatelessWidget {
  final Jewelry jewelry;
  const JewelryCard({super.key, required this.jewelry});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Image.asset(jewelry.image, fit: BoxFit.cover, width: double.infinity, errorBuilder: (c, e, s) => Icon(Icons.image, size: 60))),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(jewelry.name, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(jewelry.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${jewelry.price.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.pink)),
                    IconButton(
                      icon: Icon(Icons.edit, size: 18),
                      onPressed: () {
                        final ctrl = TextEditingController(text: jewelry.price.toString());
                        showDialog(context: context, builder: (ctx) => AlertDialog(
                          title: Text('Actualizar precio'),
                          content: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: InputDecoration(prefixText: '\$ ')),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancelar')),
                            ElevatedButton(onPressed: () {
                              final p = double.tryParse(ctrl.text) ?? jewelry.price;
                              Provider.of<JewelryProvider>(context, listen: false).updatePrice(jewelry.id, p);
                              Navigator.pop(ctx);
                            }, child: Text('Guardar')),
                          ],
                        ));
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