import 'package:flutter/material.dart';
import '../widgets/custom_App_Bar.dart';
import '../widgets/widgets.dart';
import '../consts/app_constants.dart';

/// ******************** NearScreen ********************
/// Purpose       : Acts as the main screen of the application,
///                 displaying all core widgets and components.
/// Description   : This screen contains the page header, Near Card,
///                 RMS section for quick actions, and the Analytics section.
///                 It also integrates a bottom navigation bar for app-wide navigation.
/// Usage         : Used as the default entry point after authentication
///                 to provide quick access to the app’s main features.
/// Author        : Abdelrahman
/// ****************************************************
class NearScreen extends StatelessWidget {
  const NearScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            NearCardWidget(),
            SizedBox(height: AppConstants.extraLargePadding),
            RMSWidget(),
            SizedBox(height: AppConstants.extraLargePadding),
            AnalyticsWidget(),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(child: CustomBottomNavigationWidget()),
    );
  }
}
