import 'package:flutter/material.dart';

/// ******************** CustomTextfild ********************
/// Purpose       : Creates a standardized, reusable text input field.
/// Description   : A stateless widget that wraps a TextField, applying consistent
///                 visual styling including rounded borders (OutlineInputBorder)
///                 and a label text for user guidance.
/// Usage         : Used for capturing user input (e.g., email and password)
///                 across different screens, ensuring uniform UI appearance.
/// Author        : Islam Sayed
/// ********************************************************
class CustomTextfild extends StatelessWidget {
  // 1. Controller: Required for managing the text input state.
  final TextEditingController controller;
  // 2. Label Text: The hint text displayed above the input field.
  final String l_text;

  /// Constructor for CustomTextfild.
  const CustomTextfild(this.controller, this.l_text, {super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,

      decoration: InputDecoration(
        // The label text passed from the parent widget (e.g., 'email' or 'password')
        labelText: l_text,
        // Applies rounded corners to the border
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        // Ensures the input field uses the secondary color for focus state
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.blue.shade700,
            width: 2.0,
          ), // يمكنك استخدام لون التطبيق هنا
        ),
      ),
    );
  }
}
