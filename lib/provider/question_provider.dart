import 'package:flutter/material.dart';
import 'package:review_app/models/question_list_model.dart';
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
}
