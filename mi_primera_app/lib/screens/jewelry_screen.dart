import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/jewelry_provider.dart';
import '../widgets/category_buttons.dart';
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
    Future.microtask(() => Provider.of<JewelryProvider>(context, listen: false).load());
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JewelryProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('VIRTUOSA ✨')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            CategoryButtons(),
            SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 10, mainAxisSpacing: 10),
                itemCount: provider.filtered.length,
                itemBuilder: (c, i) => JewelryCard(jewelry: provider.filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}