class StaffModel {
  int id;
  String name;
  String email;
  String phone;
  String role;
  bool isActive;
  DateTime? createdAt;
  DateTime? lastLogin;

  StaffModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.isActive,
    this.createdAt,
    this.lastLogin,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) => StaffModel(
    id: json["id"] ?? 0,
    name: json["name"] ?? "",
    email: json["email"] ?? "",
    phone: json["phone"] ?? "",
    role: json["role"] ?? "",
    isActive: json["is_active"] ?? false,
    createdAt: json["created_at"] != null 
        ? DateTime.tryParse(json["created_at"]) 
        : null,
    lastLogin: json["last_login"] != null 
        ? DateTime.tryParse(json["last_login"]) 
        : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "role": role,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "last_login": lastLogin?.toIso8601String(),
  };
}