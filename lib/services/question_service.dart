
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/question_list_model.dart';
import 'package:review_app/models/review_model.dart';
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




  /// 🔹 Submit feedback + ratings to API
/// 🔹 Submit feedback + ratings to API (with refresh token handling)
Future<bool> submitFeedback(QuestionRatingModel model) async {
  final url = Uri.parse('$regApi/ratings/submit');
  print("📡 Submitting feedback to: $url");

  try {
    // 🔹 Add authorization header
    var headers = {
      "Content-Type": "application/json",
      if (_authService.token != null)
        "Authorization": "Bearer ${_authService.token}",
    };

    // 🔹 First attempt
    var response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(model.toJson()),
    );

    print("📥 Response: ${response.statusCode}");

    if (response.statusCode == 200) {
      print("✅ Feedback submitted successfully: ${response.body}");
      return true;
    }

    // 🔹 Handle expired token
    if (response.statusCode == 401) {
      print("⚠️ Access token expired. Attempting refresh...");

      final refreshed = await _authService.refreshToken();
      if (refreshed) {
        print("🔄 Token refreshed successfully. Retrying request...");

        headers = {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${_authService.token}",
        };

        response = await http.post(
          url,
          headers: headers,
          body: jsonEncode(model.toJson()),
        );

        if (response.statusCode == 200) {
          print("✅ Feedback submitted after token refresh: ${response.body}");
          return true;
        } else {
          print("❌ Retry failed: ${response.statusCode} -> ${response.body}");
          return false;
        }
      } else {
        print("❌ Refresh token invalid. Logging out...");
         _authService.logout();
        return false;
      }
    }

    print("❌ Server error: ${response.statusCode} -> ${response.body}");
    return false;
  } catch (e) {
    print("⚠️ Exception submitting feedback: $e");
    return false;
  }
}


}
