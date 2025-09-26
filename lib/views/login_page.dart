import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:review_app/provider/login_cred_provider.dart';
import 'package:review_app/views/home.dart';
import 'package:review_app/widgets/primary_button.dart';
import 'package:review_app/widgets/login_form.dart';
import 'package:provider/provider.dart';

class FormClass extends StatefulWidget {
  const FormClass({super.key});

  @override
  State<FormClass> createState() => _FormClassState();
}

class _FormClassState extends State<FormClass> {
  String selected = "Yes"; // default radio

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      resizeToAvoidBottomInset: true, // 🔹 allows body to move up on keyboard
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
            child: SingleChildScrollView(
              // 🔹 prevents overflow when keyboard opens
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildLogo(),
                  const SizedBox(height: 50),

                  const LoginFormWidget(),

                  const Padding(padding: EdgeInsets.all(8.0)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Logo
  Widget _buildLogo() => const Image(
    image: AssetImage("assets/main-logo2.png"),
    width: 110,
    height: 110,
  );
}
