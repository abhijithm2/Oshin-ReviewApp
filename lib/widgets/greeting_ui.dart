import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:review_app/widgets/main_logo.dart';

class GreetingUi extends StatelessWidget {
  final bool isNew;
  final String? name;      // optional: show user name if available
  final String? message;   // optional: raw message from server

  const GreetingUi({
    super.key,
    required this.isNew,
    this.name,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final title = isNew ? 'Hi there' : 'Welcome back';
    final subtitle = name != null ? 'Nice to see you, $name' : (message ?? '');

    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          const MainLogo(),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64092F),
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: GoogleFonts.inter(fontSize: 16),
            ),
          ],
        ],
      ),
    );
  }
}
