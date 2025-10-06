import 'package:flutter/material.dart';
import '../consts/Colors.dart';

/// ******************** CustomAppBar ********************
/// Purpose       : Creates a reusable custom AppBar widget without the default
///                 back button, providing a consistent navigation bar design
///                 across the application.
/// Description   : This AppBar uses the application’s navigation bar color
///                 and displays a centered logo image. It is designed to
///                 replace the default AppBar for a clean and branded layout,
///                 especially on main screens like the Home Screen.
/// Usage         : Used in screens where a back button is unnecessary
///                 (e.g., Home, Dashboard).
/// Author        : Abdelrahman
/// ******************************************************
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: App_color.App_nav_bar,
      title: Center(
        child: Image.asset(
          'lib/assets/font.png',
          width: 120,
          height: 120,
        ),
      ),
      automaticallyImplyLeading: false, // Removes the default back button
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
