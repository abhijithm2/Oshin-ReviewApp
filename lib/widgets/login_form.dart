import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/login_cred_provider.dart';
import 'package:review_app/services/auth_service.dart';
import 'package:review_app/views/customer_reg.dart';
import 'package:review_app/views/questions_view.dart';
import 'package:review_app/widgets/primary_button.dart' show MyButton;
import 'package:review_app/widgets/forgot_button.dart';
import 'package:review_app/widgets/question_list.dart';
import 'package:review_app/widgets/toast_helper.dart';
import 'package:review_app/widgets/toggle_button.dart';
import 'package:review_app/provider/staff_provider.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  // final AuthService = AuthService();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      border: InputBorder.none,
      filled: true,
      fillColor: Colors.white,
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF64092F), width: 2.0),
      ),
      suffixIcon: suffixIcon,
    );
  }

  //submiting form
  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    final staffProvider = context.read<StaffProvider>();
    final success = await staffProvider.loginAndFetchStaff(email, password);

    if (!success) {
      ToastHelper.showToast(
        context,
        message: staffProvider.error ?? "Login failed",
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const RegUser()),
        // MaterialPageRoute(builder: (context) => const QuestionListScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500), // 👈 fixed width
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // const ToggleButtonWidget(),
              const SizedBox(height: 20),

              // Email field
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDecoration('Enter your Email'),
                validator: (value) =>
                    (value?.isEmpty ?? true) ? 'Please enter your email' : null,
              ),
              const SizedBox(height: 20),

              // Password field
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: _inputDecoration(
                  'Enter your Password',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.grey,
                      size: 20,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                validator: (value) => (value?.isEmpty ?? true)
                    ? 'Please enter your password'
                    : null,
              ),
              const SizedBox(height: 20),
              //forgot button
              const ForgotButtonState(),
              const SizedBox(height: 20),

              Consumer<StaffProvider>(
                builder: (context, staffProvider, _) {
                  if (staffProvider.isLoading) {
                    return const CircularProgressIndicator(
                      color: Color(0xFF64092F),
                    );
                  }
                  return MyButton(text: "Submit", onPressed: _submitForm);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
