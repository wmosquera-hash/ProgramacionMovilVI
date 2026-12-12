import 'package:flutter/foundation.dart';
import '../models/jewelry_response.dart';

class CartItem {
  final Jewelry jewelry;
  int quantity;

  CartItem({
    required this.jewelry,
    this.quantity = 1,
  });

  double get subtotal => jewelry.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItems =>
      _items.fold(0, (total, item) => total + item.quantity);

  double get totalPrice =>
      _items.fold(0.0, (total, item) => total + item.subtotal);

  void addToCart(Jewelry jewelry) {
    final index = _items.indexWhere(
      (item) => item.jewelry.id == jewelry.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(jewelry: jewelry));
    }

    notifyListeners();
  }

  void increaseQuantity(int id) {
    final index = _items.indexWhere(
      (item) => item.jewelry.id == id,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(int id) {
    final index = _items.indexWhere(
      (item) => item.jewelry.id == id,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }

      notifyListeners();
    }
  }

  void removeItem(int id) {
    _items.removeWhere(
      (item) => item.jewelry.id == id,
    );

    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}