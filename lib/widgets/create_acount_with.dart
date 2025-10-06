import 'package:flutter/material.dart';

import '../consts/Colors.dart';

/// ******************** CreateAcountWith ********************
/// Purpose       : Creates a reusable, styled button for third-party account sign-in.
/// Description   : A stateless widget that displays a social media icon (Image.asset)
///                 within a circular or rounded-corner Container. It applies consistent
///                 sizing, background color, and border radius for social login options.
/// Usage         : Used within a Row on the login/sign-up screen to provide options
///                 to sign in with Google, Facebook, or Apple.
/// Author        : Islam Sayed
/// **********************************************************
class CreateAcountWith extends StatelessWidget {
  // 1. Image Path: The asset path for the social media icon.
  final String img;

  /// Constructor for CreateAcountWith.
  /// Note: The positional parameter should be required and the field should be final.
  const CreateAcountWith(this.img, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: App_color.gray_Color_app,
        // Applies a rounded shape (20) to the container.
        borderRadius:BorderRadius.circular(20),
        // Optional: Add a subtle shadow for a lifted effect, similar to the original design
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      // Displays the social icon image loaded from assets
      child: Padding(
        padding: const EdgeInsets.all(10.0), // إضافة مسافة داخلية لتصغير الأيقونة قليلاً
        child: Image.asset(img),
      ),
    );
  }
}
