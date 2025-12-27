import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/index.dart';
import '../utils/constants.dart';
import 'auth_service.dart';

class OrderService {
  final AuthService authService;

  OrderService({required this.authService});

  Future<Order> createOrder({
    required List<Map<String, dynamic>> items,
    required String shippingAddress,
    required String paymentMethod,
  }) async {
    if (authService.token == null) {
      throw Exception('Not authenticated');
    }

    try {
      final response = await http
          .post(
            Uri.parse('${ApiConstants.baseUrl}${ApiConstants.orders}'),
            headers: _getHeaders(),
            body: jsonEncode({
              'items': items,
              'shipping_address': shippingAddress,
              'payment_method': paymentMethod,
            }),
          )
          .timeout(ApiConstants.connectTimeout);

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Order.fromJson(data);
      } else {
        throw Exception('Failed to create order: ${response.body}');
      }
    } catch (e) {
      throw Exception('Create order error: $e');
    }
  }

  Future<Order> getOrderDetail(int orderId) async {
    if (authService.token == null) {
      throw Exception('Not authenticated');
    }

    try {
      final response = await http
          .get(
            Uri.parse(
              '${ApiConstants.baseUrl}${ApiConstants.orderDetail}/$orderId',
            ),
            headers: _getHeaders(),
          )
          .timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Order.fromJson(data);
      } else {
        throw Exception('Failed to load order');
      }
    } catch (e) {
      throw Exception('Get order detail error: $e');
    }
  }

  Future<OrdersResponse> getCustomerOrders({
    int customerId = 0,
    int page = 1,
    int limit = 10,
    String? status,
  }) async {
    if (authService.token == null) {
      throw Exception('Not authenticated');
    }

    try {
      final params = <String, dynamic>{'page': page, 'limit': limit};

      if (status != null && status.isNotEmpty) {
        params['status'] = status;
      }

      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.orders}',
      ).replace(queryParameters: params.cast<String, String>());

      final response = await http
          .get(uri, headers: _getHeaders())
          .timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return OrdersResponse.fromJson(data);
      } else {
        throw Exception('Failed to load orders');
      }
    } catch (e) {
      throw Exception('Get customer orders error: $e');
    }
  }

  Future<Order> updateOrderStatus(int orderId, String newStatus) async {
    if (authService.token == null) {
      throw Exception('Not authenticated');
    }

    try {
      final response = await http
          .put(
            Uri.parse(
              '${ApiConstants.baseUrl}${ApiConstants.orderStatus}/$orderId/status',
            ),
            headers: _getHeaders(),
            body: jsonEncode({'status': newStatus}),
          )
          .timeout(ApiConstants.connectTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Order.fromJson(data);
      } else {
        throw Exception('Failed to update order status');
      }
    } catch (e) {
      throw Exception('Update order status error: $e');
    }
  }

  Future<Order> payOrder(int orderId, String paymentMethod) async {
    if (authService.token == null) {
      throw Exception('Not authenticated');
    }

    try {
      final response = await http
          .post(
            Uri.parse(
              '${ApiConstants.baseUrl}${ApiConstants.orderPayment}/$orderId/pay',
            ),
            headers: _getHeaders(),
            body: jsonEncode({'payment_method': paymentMethod}),
          )
          .timeout(ApiConstants.connectTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Order.fromJson(data);
      } else {
        throw Exception('Payment failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Pay order error: $e');
    }
  }

  Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${authService.token}',
    };
  }
}
