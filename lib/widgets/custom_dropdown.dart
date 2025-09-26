// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:review_app/provider/dropdown_provider.dart';

// class CustomDropdown extends StatelessWidget {
//   const CustomDropdown({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final dropdownProvider = Provider.of<DropdownProvider>(context);

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Color(0xFF64092F), width: 1.5),
//       ),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           value: dropdownProvider.selectedValue,
//           isExpanded: true,
//           icon: const Icon(

//             FontAwesomeIcons.chevronDown,
//             color: Color(0xFF64092F),
//             size: 16,
//           ),
//           style: const TextStyle(fontSize: 16, color: Color(0xFF64092F)),
//           dropdownColor: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           onChanged: (value) {
//             if (value != null) {
//               dropdownProvider.setSelectedValue(value);
//             }
//           },
//           items: dropdownProvider.items
//               .map(
//                 (val) => DropdownMenuItem<String>(
//                   value: val,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 8.0),
//                     child: Text(val),
//                   ),
//                 ),
//               )
//               .toList(),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:review_app/provider/dropdown_provider.dart';

class CustomDropdown extends StatelessWidget {
  const CustomDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final dropdownProvider = Provider.of<DropdownProvider>(context);

    return Container(
      width: double.infinity, // This provides finite width constraint
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF64092F), width: 1.5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: dropdownProvider.selectedValue,
          isExpanded: true,
          icon: const Icon(
            FontAwesomeIcons.chevronDown,
            color: Color(0xFF64092F),
            size: 16,
          ),
          style: const TextStyle(fontSize: 16, color: Color(0xFF64092F)),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(12),
          onChanged: (value) {
            if (value != null) {
              dropdownProvider.setSelectedValue(value);
            }
          },
          items: dropdownProvider.items
              .map(
                (val) => DropdownMenuItem<String>(
                  value: val,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(val),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
