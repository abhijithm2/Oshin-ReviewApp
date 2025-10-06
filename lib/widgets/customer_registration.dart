import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/customer_reg_provider.dart';
import 'package:review_app/utils/validation_utils.dart';
import 'package:review_app/views/customer_reg.dart';
import 'package:review_app/views/questions_view.dart';
import 'package:review_app/widgets/main_logo.dart';
import 'package:review_app/widgets/primary_button.dart';
import 'package:review_app/widgets/toast_helper.dart';

class RegUserFormWidget extends StatefulWidget {
  const RegUserFormWidget({super.key});

  @override
  State<RegUserFormWidget> createState() => _RegUserFormWidgetState();
}

class _RegUserFormWidgetState extends State<RegUserFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mailController = TextEditingController();
  final _phoneController = TextEditingController();
  bool isNew = true;

  @override
  void dispose() {
    _nameController.dispose();
    _mailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label) => InputDecoration(
    labelText: label,
    border: InputBorder.none,
    filled: true,
    fillColor: Colors.white,
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xFF64092F), width: 1.0),
    ),
    enabledBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey, width: 1.0),
    ),
    errorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 1.0),
    ),
  );
Future<void> _registerUser() async {
  if (!_formKey.currentState!.validate()) return;

  final customerProvider = context.read<CustomerRegProvider>();
  final success = await customerProvider.registerAndFetchCustomer(
    _nameController.text.trim(),
    _mailController.text.trim(),
    _phoneController.text.trim(),
    isNew,
  );

  if (!success) {
    ToastHelper.showToast(
      context,
      message: customerProvider.error ?? "Registration failed",
    );
  } else {
    // Navigate to success page with the three values
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionListScreen(
          name: _nameController.text.trim(),
          email: _mailController.text.trim(),
          phone: _phoneController.text.trim(),
        ),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const MainLogo(),
              const SizedBox(height: 50),
              Text(
                "Guest Information",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF64092F),
                ),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration("Customer Name"),
                validator: ValidationUtils.validateName,
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _mailController,
                decoration: _inputDecoration("Customer Email"),
                validator: ValidationUtils.validateEmail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _phoneController,
                decoration: _inputDecoration("Customer Phone"),
                validator: ValidationUtils.validatePhone,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(15),
                ],
              ),

              const SizedBox(height: 16),
              MyButton(text: "Proceed", onPressed: _registerUser),
            ],
          ),
        ),
      ),
    );
  }
}
