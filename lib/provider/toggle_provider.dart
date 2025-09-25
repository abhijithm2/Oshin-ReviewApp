import 'package:flutter/foundation.dart';

class ToggleProvider with ChangeNotifier {
  bool _isLogin = true;

  bool get isLogin => _isLogin;

  void toggleToLogin() {
    print("login clicked");
    _isLogin = true;
    notifyListeners();
  }

  void toggleToSignup() {
    print("signup clicked");
    _isLogin = false;
    notifyListeners();
  }

  void toggle() {
    _isLogin = !_isLogin;
    notifyListeners();
  }
}