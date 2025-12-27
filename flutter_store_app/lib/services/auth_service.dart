import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/index.dart';
import '../utils/constants.dart';

class AuthService {
  static const String _tokenKey = 'auth_token';
  static const String _customerKey = 'customer_data';
  static const String _studentIdKey = 'student_id';

  String? _token;
  Customer? _customer;
  String? _studentId;

  String? get token => _token;
  Customer? get customer => _customer;
  String? get studentId => _studentId;
  bool get isAuthenticated => _token != null;

  Future<void> loadSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
    _studentId = prefs.getString(_studentIdKey);

    final customerJson = prefs.getString(_customerKey);
    if (customerJson != null) {
      _customer = Customer.fromJson(jsonDecode(customerJson));
    }
  }

  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConstants.baseUrl}${ApiConstants.login}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(ApiConstants.connectTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        final loginResponse = LoginResponse.fromJson(data);

        // Save to local storage
        _token = loginResponse.token;
        _customer = loginResponse.customer;
        _studentId = loginResponse.studentId;

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_tokenKey, loginResponse.token);
        await prefs.setString(
          _customerKey,
          jsonEncode(loginResponse.customer.toJson()),
        );
        await prefs.setString(_studentIdKey, loginResponse.studentId);

        return loginResponse;
      } else {
        throw Exception('Login failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  Future<Customer> register({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConstants.baseUrl}${ApiConstants.register}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'email': email,
              'password': password,
              'full_name': fullName,
              'phone_number': phoneNumber,
              'address': address,
              'city': city,
              'postal_code': postalCode,
            }),
          )
          .timeout(ApiConstants.connectTimeout);

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        return Customer.fromJson(data['customer'] as Map<String, dynamic>);
      } else {
        throw Exception('Register failed: ${response.body}');
      }
    } catch (e) {
      throw Exception('Register error: $e');
    }
  }

  Future<Customer> getProfile() async {
    if (_token == null) throw Exception('Not authenticated');

    try {
      final response = await http
          .get(
            Uri.parse('${ApiConstants.baseUrl}${ApiConstants.me}'),
            headers: _getHeaders(),
          )
          .timeout(ApiConstants.receiveTimeout);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final data = responseData['data'] as Map<String, dynamic>;
        _customer = Customer.fromJson(data);
        return _customer!;
      } else {
        throw Exception('Get profile failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Get profile error: $e');
    }
  }

  Future<void> logout() async {
    _token = null;
    _customer = null;
    _studentId = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_customerKey);
    await prefs.remove(_studentIdKey);
  }

  Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $_token',
    };
  }
}
