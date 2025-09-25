// import 'package:flutter/material.dart';

// class RadioButtonState extends StatefulWidget {
//   const RadioButtonState({super.key});

//   @override
//   State<RadioButtonState> createState() => _RadioButtonStateState();
// }

// class _RadioButtonStateState extends State<RadioButtonState> {
//     String selected = "Yes";
//   @override
//   Widget build(BuildContext context) {
//      return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Text(
//           "Do you agree?",
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: Color.fromARGB(255, 7, 207, 74),
//           ),
//         ),
//         const SizedBox(width: 20),
//         Row(
//           children: [
//             const Text("Yes"),
//             Radio<String>(
//               value: "Yes",
//               groupValue: selected,
//               activeColor: const Color(0xFF64092F),
//               onChanged: (val) => setState(() => selected = val!),
//             ),
//             const Text("No"),
//             Radio<String>(
//               value: "No",
//               groupValue: selected,
//               onChanged: (val) => setState(() => selected = val!),
//             ),
//           ],
//         ),
//       ],
//     );
//  ;
//   }
// }





import 'package:flutter/material.dart';

class RadioButtonState extends StatefulWidget {
  const RadioButtonState({super.key});

  @override
  State<RadioButtonState> createState() => _RadioButtonStateState();
}

class _RadioButtonStateState extends State<RadioButtonState> {
    String selected = "Yes";
  @override
  Widget build(BuildContext context) {
     return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          "Forgot Password",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 28, 146, 189),
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
 ;
  }
}