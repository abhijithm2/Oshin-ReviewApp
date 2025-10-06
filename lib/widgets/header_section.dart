import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:review_app/widgets/main_logo.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        MainLogo(),
        const SizedBox(height: 30),
        Text(
          "Rate Your Experience",
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF64092F),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
