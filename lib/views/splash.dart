import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:review_app/views/login_page.dart';
import 'home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      routes: {'/home': (context) => HomePage()},
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3)); // wait for 5 seconds
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginClass()),
      // MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF64092F), Color(0xFF7B143A)],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon(Icons.restaurant, size: 100, color: Colors.white),
                  Image(
                    image: Image.asset("assets/main-logo.png").image,
                    width: 150,
                    height: 150,
                  ),
                  const SizedBox(height: 50),
                  // CircularProgressIndicator(color: Color(0xFFE4B587)),
                  SizedBox(
                    width: 200, // 👈 set your desired width
                    height: 3, // optional: control thickness
                    child: LinearProgressIndicator(
                      color: const Color(0xFFE4B587),
                      backgroundColor: Colors.transparent,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // 🔹 SVG Overlay at the Bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Opacity(
              opacity: 1, // adjust transparency
              child: Image.asset(
                "assets/icon-bg.png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200, // Adjust height as needed
              ),
            ),
          ),
        ],
      ),
    );
  }
}
