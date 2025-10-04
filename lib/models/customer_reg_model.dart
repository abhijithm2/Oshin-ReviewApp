class CustomerRegisterModel {
  String? name;
  String? email;
  String? phone;

  CustomerRegisterModel({this.name, this.email, this.phone});

  CustomerRegisterModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    return data;
  }

    @override
  String toString() {
    return 'CustomerRegisterModel(name: $name, email: $email, phone: $phone)';
  }
}
