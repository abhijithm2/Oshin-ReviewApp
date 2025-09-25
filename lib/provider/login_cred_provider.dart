import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCredProvider extends ChangeNotifier {
  String? _email;
  String? _password;

  String? get email => _email;
  String? get password => _password;

  Future<void> setEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    _email = email;
    notifyListeners(); // Notify listeners that the email has changed
  }

  Future<void> setPassword(String password) async {
    final prefs = await SharedPreferences.getInstance();
    print("password from $password");
    await prefs.setString('password', password);
    _password = password;
    notifyListeners(); // Notify listeners that the email has changed
  }

  Future<void> loademail() async {
    final prefs = await SharedPreferences.getInstance();
    _email =
        prefs.getString('email') ??
        'Guest'; // Default to 'Guest' if no email is stored
    notifyListeners(); // Notify listeners that the email has been loaded
  }
}
