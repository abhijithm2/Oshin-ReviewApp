import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/models/review_model.dart';
import 'package:review_app/provider/question_provider.dart';
import 'package:review_app/views/customer_reg.dart';
import 'package:review_app/widgets/customer_registration.dart';
import 'package:review_app/widgets/header_section.dart';
import 'package:review_app/widgets/question_list_section.dart';
import 'package:review_app/widgets/feedback_section.dart';
import 'package:review_app/widgets/thankyou_ui.dart';
import 'package:review_app/widgets/toast_helper.dart';

class QuestionListScreen extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  const QuestionListScreen({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<QuestionListScreen> createState() => _QuestionListScreenState();
}

class _QuestionListScreenState extends State<QuestionListScreen> {
  final TextEditingController _feedbackController = TextEditingController();
  final Map<int, double> _ratings = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<QuestionProvider>(
        context,
        listen: false,
      ).fetchQuestions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuestionProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/icon-white.png",
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const HeaderSection(),
                Expanded(
                  child: QuestionListSection(
                    provider: provider,
                    ratings: _ratings,
                    onRatingChange: (index, value) {
                      setState(() => _ratings[index] = value);
                    },
                  ),
                ),
                FeedbackSection(
                  controller: _feedbackController,
                  onSubmit: _handleSubmit,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleSubmit() async {
    final provider = Provider.of<QuestionProvider>(context, listen: false);
    final feedback = _feedbackController.text.trim();

    // 🔹 Feedback empty
    if (feedback.isEmpty) {
      ToastHelper.showToast(context, message: "Please write your feedback.");
      return;
    }

    // 🔹 No ratings
    if (_ratings.isEmpty) {
      ToastHelper.showToast(
        context,
        message: "Please rate at least one question.",
      );
      return;
    }

    // 🔹 Prepare question ratings
    final questionRatings = provider.questions.asMap().entries.map((entry) {
      final index = entry.key;
      final question = entry.value;
      final rating = _ratings[index] ?? 0.0;

      // Ensure minimum rating of 1 to prevent 422
      final validatedRating = rating < 0.5 ? 0.5 : rating;

      return QuestionRatings(
        questionId: question.id ?? 0,
        ratingValue: (validatedRating * 2).toInt(), // API expects 1–10 scale
      );
    }).toList();

    // 🔹 Build model using the passed values
    final model = QuestionRatingModel(
      customerEmail: widget.email, // Use the passed email
      customerName: widget.name, // Use the passed name
      customerPhone: widget.phone, // Use the passed phone
      questionRatings: questionRatings,
      suggestions: feedback,
    );

    // 🔹 Show loader
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: Color(0xFF64092F)),
      ),
    );

    // 🔹 Submit via provider
    final success = await provider.submitFeedback(model);

    // 🔹 Hide loader
    if (mounted) Navigator.pop(context);

    // 🔹 Show toast instead of SnackBar
    ToastHelper.showToast(
      context,
      message: success
          ? "Feedback submitted successfully ✅"
          : "Failed to submit feedback ❌",
    );

    if (success) {
      _feedbackController.clear();
      setState(() => _ratings.clear()); 

      if (mounted) {
        // ✅ Navigate safely with a callback
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ThankYouWidget(
              onDone: () {
                // Remove all previous routes safely
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const RegUser()),
                  (route) => false,
                );
              },
            ),
          ),
        );
      }
    } else {
      // 🔹 Show error toast only on failure
      ToastHelper.showToast(context, message: "Failed to submit feedback ❌");
    }
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }
}
