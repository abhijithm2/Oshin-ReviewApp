import 'package:flutter/material.dart';
import 'package:review_app/models/customer_reg_model.dart';
import 'package:review_app/services/auth_service.dart';
import 'package:review_app/services/register_service.dart';

class CustomerRegProvider with ChangeNotifier {
  final RegisterService _apiService = RegisterService();
  CustomerRegisterModel? _customer;
  bool _isLoading = false;
  String? _error;

  CustomerRegisterModel? get customer => _customer;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> registerAndFetchCustomer(
    String name,
    String email,
    String phone,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final customerData = await _apiService.registerCustomer(
        name,
        email,
        phone,
      );
      if (customerData != null) {
        _customer = customerData;
        print(
          "✅ customer loaded: ${customerData.name}, Role: ${customerData.email}",
        );
        return true;
      } else {
        _error = "Failed to fetch staff details";
        return false;
      }
    } catch (e) {
      _error = "Error: $e";
      print("Provider error: $e");
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
