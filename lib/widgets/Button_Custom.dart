import 'package:flutter/material.dart';

import '../consts/Colors.dart';

/// ******************** ButtonCustom ********************
/// Purpose       : Creates a standardized, reusable application button.
/// Description   : A stateless widget that wraps an ElevatedButton, applying
///                 consistent styling, padding, border radius, and the secondary
///                 app color as the background. It is designed to be used with
///                 a surrounding Container for custom shadow effects.
/// Usage         : Used for primary actions like 'Sign in' across the application.
/// Author        : Islam Sayed
/// ******************************************************
class ButtonCustom extends StatelessWidget {

   ButtonCustom({
    super.key,
    required this.function,
  });
  VoidCallback function ;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        // Set vertical padding for consistent button height
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          // Applies the corner radius to match the parent Container's decoration
          borderRadius: BorderRadius.circular(12),
        ),
        // Uses the secondary color for the background
        backgroundColor: App_color.Scound_Color_App,
        // Elevation is typically set to 0 when an external shadow is provided (like in LoginScreen)
        elevation: 0,
      ),
      onPressed: function,
      child: const Text(
        "Sign in",
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
