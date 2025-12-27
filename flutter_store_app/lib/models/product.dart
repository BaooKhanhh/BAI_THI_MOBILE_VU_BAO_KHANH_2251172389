class Product {
  final int id;
  final String name;
  final String? description;
  final double price;
  final String category;
  final String? brand;
  final int stock;
  final String? imageUrl;
  final double rating;
  final int reviewCount;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.category,
    this.brand,
    required this.stock,
    this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _toInt(json['id']) ?? 0,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      price: _toDouble(json['price']) ?? 0.0,
      category: json['category'] as String? ?? '',
      brand: json['brand'] as String?,
      stock: _toInt(json['stock']) ?? 0,
      imageUrl: json['image_url'] as String?,
      rating: _toDouble(json['rating']) ?? 0.0,
      reviewCount: _toInt(json['review_count']) ?? 0,
      isAvailable: json['is_available'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'brand': brand,
      'stock': stock,
      'image_url': imageUrl,
      'rating': rating,
      'review_count': reviewCount,
      'is_available': isAvailable,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  bool get isInStock => stock > 0 && isAvailable;
}

class ProductsResponse {
  final List<Product> products;
  final int total;
  final int perPage;
  final int currentPage;
  final int lastPage;

  ProductsResponse({
    required this.products,
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
  });

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    // Laravel pagination có nested 'data' field
    // Structure: {data: [...], total, per_page, current_page, last_page}
    final productsData = json['data'];
    final List<dynamic> productsList;
    int total = 0;
    int perPage = 15;
    int currentPage = 1;
    int lastPage = 1;

    if (productsData is List) {
      // Nếu 'data' đã là List (trường hợp không pagination)
      productsList = productsData;
      total = json['total'] as int? ?? productsList.length;
      perPage = json['per_page'] as int? ?? 15;
      currentPage = json['current_page'] as int? ?? 1;
      lastPage = json['last_page'] as int? ?? 1;
    } else if (productsData is Map<String, dynamic>) {
      // Nếu 'data' là Map (trường hợp có pagination nested)
      productsList = productsData['data'] as List? ?? [];
      total = productsData['total'] as int? ?? 0;
      perPage = productsData['per_page'] as int? ?? 15;
      currentPage = productsData['current_page'] as int? ?? 1;
      lastPage = productsData['last_page'] as int? ?? 1;
    } else {
      productsList = [];
    }

    return ProductsResponse(
      products: productsList
          .map((p) => Product.fromJson(p as Map<String, dynamic>))
          .toList(),
      total: total,
      perPage: perPage,
      currentPage: currentPage,
      lastPage: lastPage,
    );
  }
}

int? _toInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  if (value is num) return value.toInt();
  return null;
}

double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}
