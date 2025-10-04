import 'dart:convert';
import 'dart:developer';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:review_app/models/customer_reg_model.dart';

class RegisterService {
  final regApi = dotenv.env['Api_test'];

  Future<CustomerRegisterModel?> registerCustomer(
    String name,
    String mail,
    String phone,
    bool isNew,
  ) async {
    log("inside regiter user api seriv == $name $mail $phone $isNew");
    final uri = Uri.parse('$regApi/auth/register-customer');

    print(uri);

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'name': name, 'email': mail, 'phone': phone}),
      );
      if (response.statusCode == 200) {
        print("responsefor customer${response.body}");
        final data = jsonDecode(response.body);
        final customer = CustomerRegisterModel.fromJson(data);
        return customer;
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
