import 'package:flutter/material.dart';

class ToastHelper {
  static void showToast(
    BuildContext context, {
    required String message,
    Color backgroundColor = const Color(0xFF64092F), // custom brand color
    Duration duration = const Duration(seconds: 3),
  }) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),

      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      // elevation: 20,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      duration: duration,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      animation: CurvedAnimation(
        parent: kAlwaysCompleteAnimation,
        curve: Curves.easeInOutCubic, // smoother transition
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
