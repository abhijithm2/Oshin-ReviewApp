import 'package:flutter/material.dart';

class ForgotButtonState extends StatefulWidget {
  const ForgotButtonState({super.key});

  @override
  State<ForgotButtonState> createState() => _ForgotButtonStateState();
}

class _ForgotButtonStateState extends State<ForgotButtonState> {
  // String selected = "Yes";
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          "Forgot Password",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 28, 146, 189),
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
    ;
  }
}
