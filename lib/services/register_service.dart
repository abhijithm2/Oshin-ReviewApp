import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/customer_reg_model.dart';

class RegisterService {
  final regApi = dotenv.env['Api_test'];

  Future<CustomerRegisterModel?> registerCustomer(
    String name,
    String mail,
    String phone,
  ) async {
    print("inside regiter user api serive$name $mail $phone");
    final uri = Uri.parse('$regApi/auth/register-customer');

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': mail,
          'phone': phone,
          "password": "defaultPass123",
          "role": "customer",
        }),
      );
      if (response.statusCode == 200) {
        print("response${response.body}");
      } else {
        print("eroor${response.body}");
      }
    } catch (e) {
      print("Fetch error: $e");
      return null;
    }
    return null;
  }
}
