class CartItem {
  final int productId;
  final String productName;
  final double price;
  int quantity;
  final String? productImage;
  final int availableStock;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.productImage,
    required this.availableStock,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({
    int? productId,
    String? productName,
    double? price,
    int? quantity,
    String? productImage,
    int? availableStock,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      productImage: productImage ?? this.productImage,
      availableStock: availableStock ?? this.availableStock,
    );
  }
}
