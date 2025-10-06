import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import '../consts/Colors.dart';

class CustomBottomNavigationWidget extends StatefulWidget {
  const CustomBottomNavigationWidget({super.key});

  @override
  State<CustomBottomNavigationWidget> createState() =>
      _CustomBottomNavigationWidgetState();
}

class _CustomBottomNavigationWidgetState
    extends State<CustomBottomNavigationWidget> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      backgroundColor: App_color.App_nav_bar,
      // buttonBackgroundColor: const Color.fromARGB(66, 0, 0, 0),
      height: 60,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 300),
      items: [
        Icon(Icons.home, size: 30, color: const Color.fromARGB(255, 0, 0, 0)),
        Icon(
          Icons.people_outline,
          size: 30,
          color: const Color.fromARGB(255, 0, 0, 0),
        ),
        Icon(
          Icons.person_outline,
          size: 30,
          color: const Color.fromARGB(255, 0, 0, 0),
        ),
        Icon(Icons.apps, size: 30, color: const Color.fromARGB(255, 0, 0, 0)),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 114, 80, 239),
                Colors.red.shade600,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
      index: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
        // Handle navigation here if needed
      },
    );
  }
}
