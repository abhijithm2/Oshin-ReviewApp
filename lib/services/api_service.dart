import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final regApi = dotenv.env['Api_test'];
  String? _token;

  Future<bool> login(String email, String password) async {
    final uri = Uri.parse('$regApi/auth/login');
    try {
      final res = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        _token = data['access_token'] ?? data['token'];
        print("✅ Login success, token: ${_token?.substring(0, 20)}...");
        return true;
      }
      print("Login failed: ${res.statusCode} -> ${res.body}");
      return false;
    } catch (e) {
      print("Login error: $e");
      return false;
    }
  }

  Future<void> fetchRegUser(String email, String password) async {
    if (_token == null && !await login(email, password)) return;

    final uri = Uri.parse('$regApi/auth/profile');
    try {
      final res = await http.get(
        uri,
        headers: {'Authorization': 'Bearer $_token'},
      );

      print("📊 Status: ${res.statusCode}");
      if (res.statusCode == 200) {
        print("✅ User details: ${res.body}");
      } else {
        print("Failed to fetch: ${res.body}");
      }
    } catch (e) {
      print(" Fetch error: $e");
    }
  }
}
