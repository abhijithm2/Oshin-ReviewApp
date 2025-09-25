import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCredProvider extends ChangeNotifier {
  String? _name;
  String? _password;

  String? get name => _name;
  String? get password => _password;

  Future<void> setName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    _name = name;
    notifyListeners(); // Notify listeners that the name has changed
  }

  Future<void> setPassword(String password) async {
    final prefs = await SharedPreferences.getInstance();
    print("password from $password");
    await prefs.setString('password', password);
    _password = password;
    notifyListeners(); // Notify listeners that the name has changed
  }

  Future<void> loadName() async {
    final prefs = await SharedPreferences.getInstance();
    _name =
        prefs.getString('name') ??
        'Guest'; // Default to 'Guest' if no name is stored
    notifyListeners(); // Notify listeners that the name has been loaded
  }
}
