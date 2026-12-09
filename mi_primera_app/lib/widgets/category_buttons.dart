import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/jewelry_provider.dart';

class CategoryButtons extends StatelessWidget {
  const CategoryButtons({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JewelryProvider>(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: provider.categories.map((cat) {
          final selected = provider.selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(cat),
              selected: selected,
              onSelected: (_) => provider.selectCategory(cat),
            ),
          );
        }).toList(),
      ),
    );
  }
}