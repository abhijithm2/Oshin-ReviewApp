import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:review_app/provider/customer_reg_provider.dart';
import 'package:review_app/provider/dropdown_provider.dart';
import 'package:review_app/provider/login_cred_provider.dart';
import 'package:review_app/provider/question_provider.dart';
import 'package:review_app/provider/staff_provider.dart';
import 'package:review_app/provider/toggle_provider.dart';
import 'package:provider/provider.dart';
import 'package:review_app/views/splash.dart';

void main() async {
  await dotenv.load(fileName: ".env");

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginCredProvider(), lazy: false),
        ChangeNotifierProvider(create: (_) => ToggleProvider()),
        ChangeNotifierProvider(create: (_) => StaffProvider()),
        ChangeNotifierProvider(create: (_) => DropdownProvider()),
        ChangeNotifierProvider(create: (_) => CustomerRegProvider()),
        ChangeNotifierProvider(create: (_) => QuestionProvider())
      ], // provide object
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
    // return MaterialApp(debugShowCheckedModeBanner: false, home: GreetingScreen());
  }
}
