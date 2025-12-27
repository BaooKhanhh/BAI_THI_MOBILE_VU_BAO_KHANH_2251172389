import 'package:flutter/material.dart';
import '../models/index.dart';

class AuthProvider extends ChangeNotifier {
  Customer? _customer;
  String? _token;
  String? _studentId;
  bool _isLoading = false;
  String? _error;

  Customer? get customer => _customer;
  String? get token => _token;
  String? get studentId => _studentId;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null && _customer != null;

  void setAuth(String token, Customer customer, String studentId) {
    _token = token;
    _customer = customer;
    _studentId = studentId;
    _error = null;
    notifyListeners();
  }

  void setCustomer(Customer customer) {
    _customer = customer;
    notifyListeners();
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  void clear() {
    _customer = null;
    _token = null;
    _studentId = null;
    _error = null;
    notifyListeners();
  }
}
