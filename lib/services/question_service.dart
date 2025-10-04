
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/question_list_model.dart';
import 'package:review_app/services/auth_service.dart';

class QuestionService {
  final regApi = dotenv.env['Api_test'];
  final AuthService _authService = AuthService();

Future<List<GetQuestionModel>?> getQuestionList() async {
  final uri = Uri.parse('$regApi/questions');
  print("📡 Fetching questions from: $uri");

  try {
    final headers = {
      'Content-Type': 'application/json',
      if (_authService.token != null)
        'Authorization': 'Bearer ${_authService.token}',
    };

    var response = await http.get(uri, headers: headers);
    print("📥 Response: ${response.statusCode}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> data = decoded['questions']; // 👈 Fix here
      print("✅ Questions fetched: ${data.length}");
      return data.map((e) => GetQuestionModel.fromJson(e)).toList();
    }

    if (response.statusCode == 401) {
      print("⚠️ Token expired, trying refresh...");
      final refreshed = await _authService.refreshToken();

      if (refreshed) {
        final retryHeaders = {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${_authService.token}',
        };
        response = await http.get(uri, headers: retryHeaders);

        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body);
          final List<dynamic> data = decoded['questions']; // 👈 Fix here too
          print("✅ Retried successfully after refresh");
          return data.map((e) => GetQuestionModel.fromJson(e)).toList();
        } else {
          print("❌ Retry failed: ${response.statusCode} -> ${response.body}");
        }
      } else {
        print("❌ Refresh token invalid. Logging out user...");
        _authService.logout();
      }
    } else {
      print(" API Error: ${response.statusCode} - ${response.body}");
    }
  } catch (e) {
    print("⚠️ Fetch error: $e");
  }

  return null;
}


}
