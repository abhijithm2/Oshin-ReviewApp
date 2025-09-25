import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/toggle_provider.dart';

class ToggleButtonWidget extends StatelessWidget {
  const ToggleButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final toggleProvider = Provider.of<ToggleProvider>(context);
    bool isLogin = toggleProvider.isLogin;

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          // Smooth sliding background
          AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.fastOutSlowIn,
            margin: EdgeInsets.only(
              left: isLogin ? 0 : MediaQuery.of(context).size.width * 0.5,
            ),
            width: MediaQuery.of(context).size.width * 0.5,
            decoration: BoxDecoration(
              color: const Color(0xFF64092F),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => toggleProvider.toggleToLogin(),
                  child: Container(
                    color: Colors.transparent,
                    alignment: Alignment.center,
                    child: Text(
                      "LOGIN",
                      style: GoogleFonts.playfairDisplay(
                        color: isLogin ? Colors.white : const Color(0xFF64092F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => toggleProvider.toggleToSignup(),
                  child: Container(
                    color: Colors.transparent,
                    alignment: Alignment.center,
                    child: Text(
                      "SIGN UP",
                      style: GoogleFonts.playfairDisplay(
                        color: !isLogin ? Colors.white : const Color(0xFF64092F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}