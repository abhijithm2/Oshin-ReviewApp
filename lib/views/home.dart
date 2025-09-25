import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/login_cred_provider.dart';

import 'package:review_app/views/form_page.dart';
import 'package:review_app/widgets/button.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = context.watch<LoginCredProvider>().email ?? 'Guest';

    return Scaffold(
      backgroundColor: const Color(0xFFFCECDA),
      appBar: _buildAppBar(context),
      body: _buildBody(context, email),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  /// ✅ AppBar
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      centerTitle: true,
    );
  }

  /// ✅ Body with background + main content
  Widget _buildBody(
    BuildContext context,
    String name,
  ) {
    return Center(
      child: Stack(
        children: [
          // Background
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/icon-white.png",
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
              height: 200,
            ),
          ),

          // Main content
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLogo(),
                _buildGreeting(name),
           

                MyButton(
                  text: "Stats Page",
                  onPressed: () {
                   
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ Bottom Navigation
  BottomAppBar _buildBottomNav(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
       
          IconButton(
            icon: const Icon(Icons.format_quote),
            onPressed: (){},
          ),
  
          IconButton(
            icon: const Icon(Icons.add), onPressed: () {  },
            
          ),
        ],
      ),
    );
  }

  /// ✅ UI Components
  Widget _buildLogo() {
    return Image.asset("assets/main-logo2.png", height: 100, width: 100);
  }

  Widget _buildGreeting(String name) {
    return Text(
      "Hello, $name",
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFF64092F),
      ),
    );
  }

}
