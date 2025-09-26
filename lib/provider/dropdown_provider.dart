import 'package:flutter/material.dart';

class DropdownProvider extends ChangeNotifier {
  final List<String> items = ["Restaurant", "Cafe", "Hotels"];
  String _selectedValue = "Restaurant";

  String get selectedValue => _selectedValue;

  void setSelectedValue(String value) {
    _selectedValue = value;
    print("selec$_selectedValue");
    notifyListeners();
  }
}
