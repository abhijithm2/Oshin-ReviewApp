import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MyButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF64092F), // same color
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        textStyle: GoogleFonts.playfairDisplay(
          // 👈 font applied here
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero, // 👈 removes the rounded corners
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFE4B587),
        ), // consistent text style
      ),
    );
  }
}
