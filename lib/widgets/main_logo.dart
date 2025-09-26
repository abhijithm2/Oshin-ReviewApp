import 'package:flutter/widgets.dart';

class MainLogo extends StatelessWidget {
  /// {@macro main_logo}
  const MainLogo({
    super.key, // ignore: unused_element
  });
  
  @override
  Widget build(BuildContext context) =>
    Image(
    image: AssetImage("assets/main-logo2.png"),
    width: 110,
    height: 110,
  );
}
