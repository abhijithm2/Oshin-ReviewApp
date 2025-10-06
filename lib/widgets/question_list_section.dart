import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:review_app/provider/question_provider.dart';
import 'package:review_app/widgets/question_list.dart';

class QuestionListSection extends StatelessWidget {
  final QuestionProvider provider;
  final Map<int, double> ratings;
  final void Function(int, double) onRatingChange;

  const QuestionListSection({
    super.key,
    required this.provider,
    required this.ratings,
    required this.onRatingChange,
  });

  @override
  Widget build(BuildContext context) {
    if (provider.isLoading) return SkeltonListView();
    if (provider.questions.isEmpty) {
      return const Center(child: Text("No questions found"));
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 600),
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: provider.questions.length,
          separatorBuilder: (_, __) => Divider(color: Colors.grey.shade300),
          itemBuilder: (context, index) {
            final question = provider.questions[index];
            final currentRating = ratings[index] ?? 0.0;

            final isMobile = MediaQuery.of(context).size.width < 600;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: isMobile
                  // 🔹 Mobile Layout: Question on top, stars below
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.questionText ?? "No text",
                          style: const TextStyle(fontSize: 16, height: 1.4),
                        ),
                        const SizedBox(height: 12),

                        RatingBar.builder(
                          initialRating: currentRating,
                          minRating: 0.5,
                          allowHalfRating: true,
                          direction: Axis.horizontal,
                          glow: true,
                          itemCount: 5,
                          itemSize: 30.0,
                          updateOnDrag: true,
                          itemBuilder: (_, __) =>
                              const Icon(Icons.star, color: Colors.amber),
                          onRatingUpdate: (value) =>
                              onRatingChange(index, value),
                        ),
                        // Center(
                        //   // ✅ stars centered in mobile
                        //   child: RatingBar.builder(
                        //     initialRating: currentRating,
                        //     minRating: 0.5,
                        //     allowHalfRating: true,
                        //     direction: Axis.horizontal,
                        //     glow: true,
                        //     itemCount: 5,
                        //     itemSize: 30.0,
                        //     updateOnDrag: true,
                        //     itemBuilder: (_, __) =>
                        //         const Icon(Icons.star, color: Colors.amber),
                        //     onRatingUpdate: (value) =>
                        //         onRatingChange(index, value),
                        //   ),
                        // ),
                      ],
                    )
                  // 🔹 Tablet/Desktop Layout: Question on left, stars on right
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            question.questionText ?? "No text",
                            style: const TextStyle(fontSize: 16, height: 1.4),
                          ),
                        ),
                        const SizedBox(width: 16),
                        RatingBar.builder(
                          initialRating: currentRating,
                          minRating: 0.5,
                          allowHalfRating: true,
                          direction: Axis.horizontal,
                          glow: true,
                          itemCount: 5,
                          itemSize: 30.0,
                          updateOnDrag: true,
                          itemBuilder: (_, __) =>
                              const Icon(Icons.star, color: Colors.amber),
                          onRatingUpdate: (value) =>
                              onRatingChange(index, value),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
