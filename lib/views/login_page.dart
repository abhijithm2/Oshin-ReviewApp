import 'package:flutter/material.dart';
import 'package:review_app/widgets/login_form.dart';
import 'package:review_app/widgets/main_logo.dart';

class LoginClass extends StatefulWidget {
  const LoginClass({super.key});

  @override
  State<LoginClass> createState() => _LoginClassState();
}

class _LoginClassState extends State<LoginClass> {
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
                  //main logo widget
                  MainLogo(),
                  const SizedBox(height: 50),
                  //loginform widget calling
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
}
