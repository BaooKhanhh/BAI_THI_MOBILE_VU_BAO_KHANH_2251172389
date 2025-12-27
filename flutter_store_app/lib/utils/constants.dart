class ApiConstants {
  // Change this to your actual API URL
  // Example: http://192.168.1.100:8000/api
  // For Android Emulator: http://10.0.2.2:8000/api
  static const String baseUrl = 'http://localhost:8000/api';

  // Timeout - increased for Chrome web
  static const Duration connectTimeout = Duration(seconds: 30);

  // Auth Endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';

  // Products Endpoints
  static const String products = '/products';
  static const String productDetail = '/products';
  static const String searchProducts = '/products/search';

  // Orders Endpoints
  static const String orders = '/orders';
  static const String orderDetail = '/orders';
  static const String orderStatus = '/orders';
  static const String orderPayment = '/orders';

  // Customers Endpoints
  static const String customers = '/customers';
  static const String customerDetail = '/customers';

  // Timeouts
  static const Duration receiveTimeout = Duration(seconds: 30);
}

class AppConstants {
  // Shipping fee (same as backend)
  static const double shippingFee = 30000.0;

  // Pagination
  static const int defaultPageSize = 10;

  // Categories
  static const List<String> categories = [
    'Electronics',
    'Clothing',
    'Food',
    'Books',
    'Toys',
  ];

  // Order Statuses
  static const List<String> orderStatuses = [
    'pending',
    'confirmed',
    'processing',
    'shipped',
    'delivered',
    'cancelled',
  ];

  // Payment Methods
  static const List<String> paymentMethods = ['cash', 'card', 'bank_transfer'];
}
