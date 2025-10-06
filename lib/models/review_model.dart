class QuestionRatingModel {
  String? customerEmail;
  String? customerName;
  String? customerPhone;
  List<QuestionRatings>? questionRatings;
  String? suggestions;

  QuestionRatingModel(
      {this.customerEmail,
      this.customerName,
      this.customerPhone,
      this.questionRatings,
      this.suggestions});

  QuestionRatingModel.fromJson(Map<String, dynamic> json) {
    customerEmail = json['customer_email'];
    customerName = json['customer_name'];
    customerPhone = json['customer_phone'];
    if (json['question_ratings'] != null) {
      questionRatings = <QuestionRatings>[];
      json['question_ratings'].forEach((v) {
        questionRatings!.add(new QuestionRatings.fromJson(v));
      });
    }
    suggestions = json['suggestions'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer_email'] = this.customerEmail;
    data['customer_name'] = this.customerName;
    data['customer_phone'] = this.customerPhone;
    if (this.questionRatings != null) {
      data['question_ratings'] =
          this.questionRatings!.map((v) => v.toJson()).toList();
    }
    data['suggestions'] = this.suggestions;
    return data;
  }
}

class QuestionRatings {
  int? questionId;
  int? ratingValue;

  QuestionRatings({this.questionId, this.ratingValue});

  QuestionRatings.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    ratingValue = json['rating_value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question_id'] = this.questionId;
    data['rating_value'] = this.ratingValue;
    return data;
  }
}
