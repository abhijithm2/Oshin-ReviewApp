import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/question_provider.dart';
import 'package:review_app/widgets/question_list.dart';

class QuestionListScreen extends StatefulWidget {
  const QuestionListScreen({super.key});

  @override
  State<QuestionListScreen> createState() => _QuestionListScreenState();
}

class _QuestionListScreenState extends State<QuestionListScreen> {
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
      appBar: AppBar(title: const Text("Questions")),
      body: provider.isLoading
          ? const QuestionListView()
          : provider.questions.isEmpty
          ? const Center(child: Text("No questions found"))
          : ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: provider.questions.length,
              itemBuilder: (context, index) {
                final question = provider.questions[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 10,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    title: Text(question.questionText ?? "No text"),
                    subtitle: Text(
                      "Category: ${question.category ?? 'Unknown'}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}
