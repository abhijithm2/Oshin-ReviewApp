import 'package:flutter/material.dart';
import 'package:review_app/models/customer_reg_model.dart';
import 'package:review_app/services/auth_service.dart';
import 'package:review_app/services/register_service.dart';
import 'dart:developer';

class CustomerRegProvider with ChangeNotifier {
  final RegisterService _AuthService = RegisterService();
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
    bool isNew,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final customerData = await _AuthService.registerCustomer(
        name,
        email,
        phone,
        isNew,
      );
      print("customer data in truy${customerData.toString()}");
      print("customer data in truy $customerData");

      if (customerData != null) {
        _customer = customerData;
        print(
          "✅ customer loaded: ${customerData.name}, Role: ${customerData.email}",
        );
        return true;
      } else {
        print("inside else from provider");
        _error = "Failed to Register User";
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
