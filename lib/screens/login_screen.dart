import 'package:flutter/material.dart';
import 'package:near/Widgets/custom_textFild.dart';
import 'package:near/consts/Colors.dart';

import '../Widgets/Button_Custom.dart';
import '../widgets/create_acount_with.dart';
import 'near_screen.dart';

/// ******************** LoginScreen ********************
/// Purpose       : Defines the primary stateful widget for the login view.
/// Description   : Holds the state for the email and password text fields,
///                 manages their controllers, and defines the overall structure
///                 of the login interface.
/// Usage         : Serves as the main entry point for the login route.
/// Author        : Islam Sayed
/// *****************************************************
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

/// ******************** _LoginScreenState ********************
/// Purpose       : Manages the mutable state and UI logic for LoginScreen.
/// Description   : Initializes text field controllers and disposes of them when
///                 the widget is removed. It contains the main build function
///                 that structures the UI elements (logo, fields, buttons).
/// Usage         : Automatically instantiated by the Flutter framework.
/// Author        : Islam Sayed
/// ***********************************************************
class _LoginScreenState extends State<LoginScreen> {
  // Controllers for managing input text and state
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final bool _isPasswordVisible = false;

  /// ******************** dispose ********************
  /// Purpose       : Cleans up resources when the state object is destroyed.
  /// Description   : Ensures that the TextEditingControllers are properly
  ///                 disposed of to prevent memory leaks in the application.
  /// Usage         : Called automatically by the Flutter framework.
  /// Author        : Islam Sayed
  /// ***************************************************
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// ******************** build ********************
  /// Purpose       : Describes the UI structure of the Login Screen.
  /// Description   : Constructs the user interface using a Scaffold, safe area,
  ///                 and SingleChildScrollView for responsiveness. It lays out
  ///                 the logo, text fields, action links (forgot password, create
  ///                 account), and social login buttons.
  /// Usage         : Called every time the widget needs to be drawn or updated.
  /// Author        : Islam Sayed
  /// *************************************************


  void _LoginScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NearScreen()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: App_color.main_App_Color,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          // Dismisses the keyboard when the user taps outside a text field.
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                // Centered cross-axis alignment to allow fixed-width widgets (like the social row) to be positioned correctly.
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'lib/assets/imgs/near_blalck_.png',
                    width: 200,
                    height: 200,
                  ),
                  const SizedBox(height: 10),
                  // SizedBox wrapper to force CustomTextfild to take full width
                  SizedBox(
                    width: double.infinity,
                    child: CustomTextfild(_emailController, 'email'),
                  ),
                  const SizedBox(height: 20),
                  // SizedBox wrapper to force CustomTextfild to take full width
                  SizedBox(
                    width: double.infinity,
                    child: CustomTextfild(_passwordController, 'password'),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot your password?",
                          style: TextStyle(color: App_color.Scound_Color_App),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  // SizedBox wrapper to force ButtonCustom container to take full width
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: ButtonCustom(
                          function: _LoginScreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Create new account",
                          style: TextStyle(color: App_color.Scound_Color_App),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Social login row using the CreateAcountWith widget
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CreateAcountWith(
                        'lib/assets/imgs/ph_google-logo-bold.png',
                      ),
                      SizedBox(width: 10),
                      CreateAcountWith(
                          'lib/assets/imgs/ic_sharp-facebook.png'
                      ),
                      SizedBox(width: 10),
                      CreateAcountWith(
                          'lib/assets/imgs/ic_baseline-apple.png'
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
