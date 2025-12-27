class OrderItem {
  final int id;
  final int orderId;
  final int productId;
  final int quantity;
  final double price;
  final DateTime createdAt;

  // Additional fields for display
  final String? productName;
  final String? productImage;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.createdAt,
    this.productName,
    this.productImage,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as int,
      orderId: json['order_id'] as int,
      productId: json['product_id'] as int,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      productName: json['product']?['name'] as String?,
      productImage: json['product']?['image_url'] as String?,
    );
  }

  double get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'product_id': productId,
      'quantity': quantity,
      'price': price,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class Order {
  final int id;
  final int customerId;
  final String orderNumber;
  final double subtotal;
  final double shippingFee;
  final double total;
  final DateTime orderDate;
  final String shippingAddress;
  final String status;
  final String? paymentMethod;
  final String paymentStatus;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderItem> orderItems;

  Order({
    required this.id,
    required this.customerId,
    required this.orderNumber,
    required this.subtotal,
    required this.shippingFee,
    required this.total,
    required this.orderDate,
    required this.shippingAddress,
    required this.status,
    this.paymentMethod,
    required this.paymentStatus,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    final items = json['order_items'] as List? ?? [];
    return Order(
      id: json['id'] as int,
      customerId: json['customer_id'] as int,
      orderNumber: json['order_number'] as String,
      subtotal: (json['subtotal'] as num).toDouble(),
      shippingFee: (json['shipping_fee'] as num? ?? 0).toDouble(),
      total: (json['total'] as num).toDouble(),
      orderDate: DateTime.parse(json['order_date'] as String),
      shippingAddress: json['shipping_address'] as String,
      status: json['status'] as String,
      paymentMethod: json['payment_method'] as String?,
      paymentStatus: json['payment_status'] as String? ?? 'pending',
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      orderItems: items
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_id': customerId,
      'order_number': orderNumber,
      'subtotal': subtotal,
      'shipping_fee': shippingFee,
      'total': total,
      'order_date': orderDate.toIso8601String(),
      'shipping_address': shippingAddress,
      'status': status,
      'payment_method': paymentMethod,
      'payment_status': paymentStatus,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get statusDisplay {
    const statusMap = {
      'pending': 'Chờ xác nhận',
      'confirmed': 'Đã xác nhận',
      'processing': 'Đang xử lý',
      'shipped': 'Đang giao',
      'delivered': 'Đã giao',
      'cancelled': 'Đã hủy',
    };
    return statusMap[status] ?? status;
  }
}

class OrdersResponse {
  final List<Order> orders;
  final int total;
  final int perPage;
  final int currentPage;
  final int lastPage;

  OrdersResponse({
    required this.orders,
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
  });

  factory OrdersResponse.fromJson(Map<String, dynamic> json) {
    // Laravel pagination có nested 'data' field
    final ordersData = json['data'];
    final List<dynamic> ordersList;

    if (ordersData is List) {
      ordersList = ordersData;
    } else if (ordersData is Map) {
      ordersList = ordersData['data'] as List? ?? [];
    } else {
      ordersList = [];
    }

    return OrdersResponse(
      orders: ordersList
          .map((o) => Order.fromJson(o as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 15,
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
    );
  }
}
