import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:review_app/widgets/custom_dropdown.dart';
import 'package:review_app/provider/dropdown_provider.dart';

class QuestionPage extends StatelessWidget {
  const QuestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dropdownProvider = Provider.of<DropdownProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hi there',
          style: GoogleFonts.playfairDisplay(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF64092F),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
  
            Text("Select Category", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const CustomDropdown(),
            const SizedBox(height: 20),
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ), // Default style
                  children: [
                    const TextSpan(text: "Please Rate Our "),
                    TextSpan(
                      text: dropdownProvider.selectedValue,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF64092F), // Your desired color
                        fontWeight:
                            FontWeight.bold, // Optional: make it bold too
                      ),
                    ),
                    const TextSpan(text: " Services"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
