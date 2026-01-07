import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  void addToCart(Product product, int quantity) {
    final existingItem = _items.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(product: product, quantity: 0),
    );
    if (existingItem.quantity == 0) {
      _items.add(CartItem(product: product, quantity: quantity));
    } else {
      existingItem.quantity += quantity;
    }
    notifyListeners();
  }

  void removeItem(int id) {
    _items.removeWhere((item) => item.product.id == id);
    notifyListeners();
  }

  void updateQuantity(int id, int quantity) {
    final item = _items.firstWhere((item) => item.product.id == id);
    if (quantity <= 0) {
      removeItem(id);
    } else {
      item.quantity = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  double get total => _items.fold(0, (sum, item) => sum + item.product.price * item.quantity);
}