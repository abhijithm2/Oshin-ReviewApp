import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/question_list_model.dart';
import 'package:review_app/models/review_model.dart';
import '../services/question_service.dart';

class QuestionProvider extends ChangeNotifier {
  bool isLoading = false;

  List<GetQuestionModel> questions = [];
  final QuestionService _service = QuestionService();

  Future<void> fetchQuestions() async {
    isLoading = true;
    notifyListeners();

    try {
      print("starting from provider");
      final result = await _service.getQuestionList();
      print("result in provider $result");
      questions = result ?? [];
    } catch (e) {
      debugPrint("Error fetching questions: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  /// 🔹 Submit feedback and ratings to API
  /// 🔹 Submit feedback & ratings
  Future<bool> submitFeedback(QuestionRatingModel model) async {
    print("📤 Submitting feedback with payload: ${model.toJson()}");

    final success = await _service.submitFeedback(model);

    if (success) {
      print("✅ Feedback successfully submitted");
    } else {
      print("❌ Failed to submit feedback");
    }
    return success;
  }
}
