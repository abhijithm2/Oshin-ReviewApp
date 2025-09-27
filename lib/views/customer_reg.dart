import 'package:flutter/material.dart';

import 'package:review_app/widgets/customer_registration.dart';

class RegUser extends StatelessWidget {
  const RegUser({super.key});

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

          /// 🔹 Centered Form Widget
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: const RegUserFormWidget(), // ✅ Use the separated widget
            ),
          ),
        ],
      ),
    );
  }
}
