import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/customer_reg_provider.dart';
import 'package:review_app/widgets/main_logo.dart';
import 'package:review_app/widgets/primary_button.dart';
import 'package:review_app/widgets/toast_helper.dart';

class RegUser extends StatefulWidget {
  const RegUser({super.key});

  @override
  State<RegUser> createState() => _RegUserState();
}

class _RegUserState extends State<RegUser> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _mailController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _mailController = TextEditingController();
    _phoneController = TextEditingController();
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
  Future<void> _registeUser() async {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final mail = _mailController.text.trim();
    final password = _phoneController.text;

    final customerProvider = context.read<CustomerRegProvider>();
    final success = await customerProvider.registerAndFetchCustomer(
      name,
      mail,
      password,
    );

    if (!success) {
      ToastHelper.showToast(
        context,
        message: customerProvider.error ?? "Login failed",
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const RegUser()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      body: Stack(
        children: [
          /// 🔹 Background Image at Bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/icon-white.png",
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),

          /// 🔹 Centered Main Content
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400),
              // 🔹 prevents overflow when keyboard opens
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MainLogo(),
                    SizedBox(height: 50),
                    Text(
                      "Guest Information",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64092F),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _nameController,
                      decoration: _inputDecoration("Customer Name"),
                    ),
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: _mailController,
                      decoration: _inputDecoration("Customer Mail"),
                    ),
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: _phoneController,
                      decoration: _inputDecoration("Customer Phone Number"),
                    ),

                    const Padding(padding: EdgeInsets.all(8.0)),
                    MyButton(text: "Proceed", onPressed: _registeUser),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
