import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/login_cred_provider.dart';
import 'package:review_app/services/api_service.dart';
import 'package:review_app/widgets/button.dart' show MyButton;
import 'package:review_app/widgets/radio_button.dart';
import 'package:review_app/widgets/toggle_button.dart';
import 'package:review_app/provider/staff_provider.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();
  //password eye
  bool _obscurePassword = true;

  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  //instance for api
  final apiService = ApiService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    final staffProvider = Provider.of<StaffProvider>(context, listen: false);
    if (_formKey.currentState!.validate()) {
      // Read values from controllers
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      // Save to provider (optional, if you want to store locally)
      await context.read<LoginCredProvider>().setEmail(email);
      await context.read<LoginCredProvider>().setPassword(password);

      // Prepare payload for API
      final payload = {
        "email": email,
        "password": password,
        // You can add more fields here if needed
      };

      print("Payload to send: $payload");

      // TODO: Send to API
      // await apiService.fetchRegUser(email, password);
      staffProvider.loginAndFetchStaff(email, password);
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
          // email field
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Please enter your Email',
              border: InputBorder.none,
              filled: true,
              fillColor: Colors.white,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF64092F), width: 2.0),
              ),
            ),
            validator: (value) => value == null || value.isEmpty
                ? 'Please enter your email'
                : null,
          ),
          const SizedBox(height: 20),
          // Password field
          // In your widget build method:
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword, // Now controlled by variable
            decoration: InputDecoration(
              labelText: 'Enter your Password',
              border: InputBorder.none,
              filled: true,
              fillColor: Colors.white,
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF64092F), width: 2.0),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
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
