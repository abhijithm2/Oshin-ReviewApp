import 'package:flutter/material.dart';

// validation_utils.dart - Create this as a separate file
class ValidationUtils {
  static String? validateName(String? value) {
    if (value?.trim().isEmpty ?? true) return 'Name is required';
    if (value!.trim().length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  static String? validateEmail(String? value) {
    if (value?.trim().isEmpty ?? true) return 'Email is required';
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(value!)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value?.trim().isEmpty ?? true) return 'Phone is required';
    if (value!.length < 10) return 'Phone must be at least 10 digits';
    return null;
  }
}
