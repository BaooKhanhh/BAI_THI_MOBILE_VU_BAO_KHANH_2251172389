import 'package:flutter/material.dart';
import '../models/index.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  int get itemCount => _items.length;

  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);

  double get shippingFee => 30000.0;

  double get total => subtotal + shippingFee;

  void addItem(
    int productId,
    String productName,
    double price,
    int quantity,
    String? productImage,
    int availableStock,
  ) {
    final index = _items.indexWhere((item) => item.productId == productId);

    if (index >= 0) {
      // Product already in cart, increase quantity
      if (_items[index].quantity + quantity <= availableStock) {
        _items[index].quantity += quantity;
      } else {
        throw Exception('Stock không đủ');
      }
    } else {
      // Add new product to cart
      _items.add(
        CartItem(
          productId: productId,
          productName: productName,
          price: price,
          quantity: quantity,
          productImage: productImage,
          availableStock: availableStock,
        ),
      );
    }
    notifyListeners();
  }

  void updateQuantity(int productId, int newQuantity) {
    final index = _items.indexWhere((item) => item.productId == productId);
    if (index >= 0) {
      if (newQuantity <= 0) {
        removeItem(productId);
      } else if (newQuantity <= _items[index].availableStock) {
        _items[index].quantity = newQuantity;
        notifyListeners();
      }
    }
  }

  void removeItem(int productId) {
    _items.removeWhere((item) => item.productId == productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> getOrderItems() {
    return _items
        .map(
          (item) => {'product_id': item.productId, 'quantity': item.quantity},
        )
        .toList();
  }
}
