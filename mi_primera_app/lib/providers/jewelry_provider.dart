import 'package:material_ui/material_ui.dart';
import '../models/jewelry_response.dart';
import '../services/jewelry_service.dart';

class JewelryProvider extends ChangeNotifier {
  List<Jewelry> _all = [];
  String _selectedCategory = 'Oro Goldfield';
  List<String> categories = ['Oro', 'Plata', 'Oro Blanco', 'Oro Goldfield'];

  List<Jewelry> get filtered => _all.where((j) => j.category == _selectedCategory).toList();
  String get selectedCategory => _selectedCategory;

  Future<void> load() async {
    _all = await JewelryService().getJewelries();
    notifyListeners();
  }

  void selectCategory(String cat) {
    _selectedCategory = cat;
    notifyListeners();
  }

  // PARA ACTUALIZAR PRECIOS DESDE LA APP
  void updatePrice(int id, double newPrice) {
    final i = _all.indexWhere((j) => j.id == id);
    if (i != -1) {
      _all[i] = Jewelry(id: _all[i].id, name: _all[i].name, category: _all[i].category, price: newPrice, image: _all[i].image, description: _all[i].description);
      notifyListeners();
    }
  }
}