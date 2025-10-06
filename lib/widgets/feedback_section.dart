import 'package:flutter/material.dart';
import 'package:review_app/widgets/primary_button.dart';

class FeedbackSection extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSubmit;

  const FeedbackSection({
    super.key,
    required this.controller,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.transparent,
      child: Column(
        children: [
          TextField(
            controller: controller,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: "Tell us what you loved or how we can improve",
              alignLabelWithHint: true,
              filled: true,
              fillColor: Colors.white,
              border: InputBorder.none,
            ),
          ),
          const SizedBox(height: 20),
          MyButton(text: "Submit", onPressed: onSubmit),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
