import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/index.dart';
import '../utils/constants.dart';
import 'auth_service.dart';

class ProductService {
  final AuthService authService;

  ProductService({required this.authService});

  Future<ProductsResponse> getProducts({
    int page = 1,
    int limit = 10,
    String? search,
    String? category,
    double? minPrice,
    double? maxPrice,
    bool availableOnly = false,
  }) async {
    try {
      final params = <String, String>{
        'page': page.toString(),
        'limit': limit.toString(),
      };

      if (search != null && search.isNotEmpty) {
        params['search'] = search;
      }
      if (category != null && category.isNotEmpty) {
        params['category'] = category;
      }
      if (minPrice != null) {
        params['min_price'] = minPrice.toString();
      }
      if (maxPrice != null) {
        params['max_price'] = maxPrice.toString();
      }
      if (availableOnly) {
        params['available_only'] = 'true';
      }

      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.products}',
      ).replace(queryParameters: params);

      final response = await http.get(uri).timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final productsData = responseData['data'];
        final pagination = responseData['pagination'] ?? {};

        final dataForParser = <String, dynamic>{
          'data': productsData,
          'total': _toInt(pagination['total']) ?? 0,
          'per_page': _toInt(pagination['per_page']) ?? limit,
          'current_page': _toInt(pagination['current_page']) ?? page,
          'last_page': _toInt(pagination['last_page']) ?? 1,
        };

        return ProductsResponse.fromJson(dataForParser);
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Get products error: $e');
    }
  }

  Future<Product> getProductDetail(int productId) async {
    try {
      final response = await http
          .get(
            Uri.parse(
              '${ApiConstants.baseUrl}${ApiConstants.productDetail}/$productId',
            ),
          )
          .timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Product.fromJson(data);
      } else {
        throw Exception('Failed to load product');
      }
    } catch (e) {
      throw Exception('Get product detail error: $e');
    }
  }

  Future<ProductsResponse> searchProducts(String query) async {
    try {
      final params = {'q': query};

      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.searchProducts}',
      ).replace(queryParameters: params);

      final response = await http.get(uri).timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final productsData = responseData['data'];
        final pagination = responseData['pagination'] ?? {};

        final dataForParser = <String, dynamic>{
          'data': productsData,
          'total': _toInt(pagination['total']),
          'per_page': _toInt(pagination['per_page']),
          'current_page': _toInt(pagination['current_page']),
          'last_page': _toInt(pagination['last_page']),
        };

        return ProductsResponse.fromJson(dataForParser);
      } else {
        throw Exception('Search failed');
      }
    } catch (e) {
      throw Exception('Search products error: $e');
    }
  }
}

int? _toInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  if (value is num) return value.toInt();
  return null;
}
