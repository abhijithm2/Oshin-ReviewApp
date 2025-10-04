import 'dart:convert';
import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/staff_model.dart';


class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final regApi = dotenv.env['Api_test'];
  String? _token;
  String? _refreshToken;

  String? get token => _token;
  String? get refreshTokenValue => _refreshToken;
  bool get isLoggedIn => _token != null;

  // --- login ---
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
        _refreshToken = data['refresh_token'];
        print("✅ Login success, token: ${_token?.substring(0, 20)}...");
        return true;
      } else {
        print("Login failed: ${res.statusCode} -> ${res.body}");
        return false;
      }
    } catch (e) {
      print("Login error: $e");
      return false;
    }
  }

  // --- refresh token ---
  Future<bool> refreshToken() async {
    print("🔄 Attempting to refresh token...");
    if (_refreshToken == null) return false;

    final uri = Uri.parse('$regApi/auth/refresh');
    try {
      final res = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_refreshToken',
        },
      );

      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        _token = data['access_token'] ?? data['token'];
        _refreshToken = data['refresh_token'];
        print("✅ Token refreshed successfully");
        return true;
      } else {
        print("Token refresh failed: ${res.statusCode} -> ${res.body}");
        return false;
      }
    } catch (e) {
      print("Token refresh error: $e");
      return false;
    }
  }

    Future<StaffModel?> fetchRegUser(String email, String password) async {
    print("inside serive");
    if (_token == null && !await login(email, password)) {
      return null;
    }

    final uri = Uri.parse('$regApi/auth/profile');
    try {
      final res = await http.get(
        uri,
        headers: {'Authorization': 'Bearer $_token'},
      );

      print("📊 Status: ${res.statusCode}");
      if (res.statusCode == 200) {
        print("✅ User details: ${res.body}");
        final jsonData = json.decode(res.body);
        print("✅ User details from json: ${jsonData}");
        return StaffModel.fromJson(jsonData);
      } else {
        print("Failed to fetch: ${res.body}");
        return null;
      }
    } catch (e) {
      print("Fetch error: $e");
      return null;
    }
  }

  void logout() {
    _token = null;
    _refreshToken = null;
    print("✅ Logged out");
  }
}
