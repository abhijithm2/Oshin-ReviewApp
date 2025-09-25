import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/login_cred_provider.dart';
import 'package:review_app/services/api_service.dart';
import 'package:review_app/widgets/button.dart' show MyButton;
import 'package:review_app/widgets/radio_button.dart';
import 'package:review_app/widgets/toggle_button.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  //instance for api
  final apiService = ApiService();

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // Read values from controllers
      final name = _nameController.text.trim();
      final password = _passwordController.text;

      // Save to provider (optional, if you want to store locally)
      await context.read<LoginCredProvider>().setName(name);
      await context.read<LoginCredProvider>().setPassword(password);

      // Prepare payload for API
      final payload = {
        "name": name,
        "password": password,
        // You can add more fields here if needed
      };

      print("Payload to send: $payload");

      // TODO: Send to API
      await apiService.fetchRegUser(name, password);
      // Handle response...
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          ToggleButtonWidget(),
          const SizedBox(height: 20),
          // Name field
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: InputBorder.none,
              filled: true,
              fillColor: Colors.white,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF64092F), width: 2.0),
              ),
            ),
            validator: (value) => value == null || value.isEmpty
                ? 'Please enter your name'
                : null,
          ),
          const SizedBox(height: 20),
          // Password field
          TextFormField(
            controller: _passwordController,
            obscureText: true, // hide password
            decoration: const InputDecoration(
              labelText: 'Enter your Password',
              border: InputBorder.none,
              filled: true,
              fillColor: Colors.white,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF64092F), width: 2.0),
              ),
            ),
            validator: (value) => value == null || value.isEmpty
                ? 'Please enter your password'
                : null,
          ),
          const SizedBox(height: 20),
          RadioButtonState(),
          const SizedBox(height: 20),
          // Submit button
          MyButton(text: "Submit", onPressed: _submitForm),
        ],
      ),
    );
  }
}
