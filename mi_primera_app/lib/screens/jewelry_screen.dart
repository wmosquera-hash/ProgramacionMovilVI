import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/jewelry_provider.dart';
import 'appointment_screen.dart';
import '../widgets/jewelry_card.dart';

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
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
