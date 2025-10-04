import 'package:flutter/foundation.dart';
import 'package:review_app/models/staff_model.dart';
import 'package:review_app/services/auth_service.dart';

class StaffProvider with ChangeNotifier {
  final AuthService _AuthService = AuthService();
  StaffModel? _staff;
  bool _isLoading = false;
  String? _error;

  StaffModel? get staff => _staff;
  bool get isLoading => _isLoading;
  String? get error => _error;

  //login function wit hprovider
  Future<bool> loginAndFetchStaff(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final staffData = await _AuthService.fetchRegUser(email, password);
      if (staffData != null) {
        _staff = staffData;
        print("✅ Staff loaded: ${staffData.name}, Role: ${staffData.role}");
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

  void logout() {
    _staff = null;
    _error = null;
    notifyListeners();
  }
}
