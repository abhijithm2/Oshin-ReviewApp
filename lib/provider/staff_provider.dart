import 'package:flutter/foundation.dart';
import 'package:review_app/models/staff_model.dart';
import 'package:review_app/services/api_service.dart';

class StaffProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  StaffModel? _staff;
  bool _isLoading = false;
  String? _error;

  StaffModel? get staff => _staff;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loginAndFetchStaff(String email, String password) async {
    print("inside [rovider]");
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final staffData = await _apiService.fetchRegUser(email, password);
      print("stafff$staffData");

      if (staffData != null) {
        _staff = staffData;
        print("✅ Staff loaded: ${staffData.name}, Role: ${staffData.role}");
      } else {
        _error = "Failed to fetch staff details";
      }
    } catch (e) {
      _error = "Error: $e";
      print("Provider error: $e");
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
