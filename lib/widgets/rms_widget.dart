import 'package:flutter/material.dart';
import '../consts/app_constants.dart';
import '../styles/app_text_styles.dart';

/// ******************** RMSWidget ********************
/// Purpose       : Displays the RMS section containing the title
///                 and two main action buttons: "Add to Near"
///                 and "Favorites".
/// Description   : This widget is placed on the Home Screen to provide
///                 quick access to RMS features like adding items to Near
///                 and managing Favorites.
/// Usage         : Placed in the home screen layout for direct access
///                 to core RMS functionality.
/// Author        : Abdelrahman
/// ****************************************************
class RMSWidget extends StatelessWidget {
  const RMSWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppConstants.rmsTitle, style: AppTextStyles.sectionTitle),
        const SizedBox(height: AppConstants.mediumPadding),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  // TODO: Add to Near functionality
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset("lib/assets/add-circle.png", width: 34, height: 34),
                      ),
                      const SizedBox(width: AppConstants.smallPadding),
                      Flexible(
                        child: Text(
                          AppConstants.addToNear,
                          style: AppTextStyles.buttonText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppConstants.mediumPadding),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  // TODO: Favorites functionality
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset("lib/assets/favorites.png", width: 34, height: 34),
                      ),
                      const SizedBox(width: AppConstants.smallPadding),
                      Flexible(
                        child: Text(
                          AppConstants.favorites,
                          style: AppTextStyles.buttonText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
