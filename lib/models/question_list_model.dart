class GetQuestionModel {
  int? id;
  String? businessType;
  String? questionText;
  int? displayOrder;
  String? category;
  bool? isActive;
  String? createdAt;

  GetQuestionModel({
    this.id,
    this.businessType,
    this.questionText,
    this.displayOrder,
    this.category,
    this.isActive,
    this.createdAt,
  });

  GetQuestionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessType = json['business_type'];
    questionText = json['question_text'];
    displayOrder = json['display_order'];
    category = json['category'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['business_type'] = this.businessType;
    data['question_text'] = this.questionText;
    data['display_order'] = this.displayOrder;
    data['category'] = this.category;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    return data;
  }

  @override
  String toString() {
    return 'GetQuestionModel{id: $id, businessType: $businessType, questionText: $questionText, displayOrder: $displayOrder, category: $category, isActive: $isActive, createdAt: $createdAt}';
  }
}
