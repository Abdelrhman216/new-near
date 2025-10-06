import 'package:flutter/material.dart';
import '../consts/app_constants.dart';
import '../screens/build_qut.dart';
import '../styles/app_text_styles.dart';

/// ******************** NearCardWidget ********************
/// Purpose       : Creates the Near Card widget that displays the Near logo,
///                 a start button, and a supporting description text.
/// Description   : This widget is shown in the home screen as a dedicated
///                 card that provides quick access to the "Near" feature.
/// Usage         : Placed inside the home screen (`NearScreen`) under the header.
/// Author        : Abdelrahman
/// *******************************************************
class NearCardWidget extends StatelessWidget {
  const NearCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppConstants.nearCardTitle,
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: AppConstants.smallPadding),
        _buildNearCard(context),
      ],
    );
  }

  Widget _buildNearCard(BuildContext context) {
    return Container(
      height: AppConstants.nearCardHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(AppConstants.mediumBorderRadius),
      ),
      child: Stack(
        children: [
          _buildNearLogo(),
          _buildStartButton(context),
          _buildBottomText(),
        ],
      ),
    );
  }

  Widget _buildNearLogo() {
    return Positioned(
      top: AppConstants.largePadding,
      left: AppConstants.largePadding,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Image.asset(
          "lib/assets/splash.gif",
          width: 30,
          height: 30,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildStartButton(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NearFlowScreen(),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: const Text(
          AppConstants.startNearButton,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomText() {
    return const Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: AppConstants.largePadding),
        child: Text(
          AppConstants.homePageIsNearYet,
          style: AppTextStyles.lightSmallText,
        ),
      ),
    );
  }
}
