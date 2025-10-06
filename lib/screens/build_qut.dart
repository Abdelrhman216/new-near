/// ******************** NearFlowScreen ********************
/// Purpose       : Acts as the main screen for the Near flow,
///                 providing options for users who have or don’t have a Near card.
/// Description   : Displays two directional arrows labeled “Yes” and “No”
///                 with corresponding buttons for each action.
/// Usage         : Used to guide users based on whether they already
///                 possess a Near card.
/// Author        : Abdelrahman
/// ****************************************************
library;

import 'package:flutter/material.dart';
import 'package:near/consts/Colors.dart';
import 'package:near/widgets/nFc_popup.dart';
import '../widgets/custom_App_Bar.dart';
import 'package:nfc_manager/nfc_manager.dart';

class NearFlowScreen extends StatelessWidget {
  const NearFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: App_color.main_App_Color,
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 0),
                child: Text(
                  "have near card?",
                  style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),

              /// Arrows and Action Buttons
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Left Column — No
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Row(
                            children: [
                              Image.asset(
                                'lib/assets/Arrow 2.png',
                                height: 400,
                                fit: BoxFit.fitHeight,
                              ),
                              const RotatedBox(
                                quarterTurns: 3,
                                child: Text(
                                  "No",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: ElevatedButton(
                            onPressed: () {
                              // TODO: Add action for NO
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 8,
                              ),
                            ),
                            child: const Text(
                              "My Profil Maker",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Space between columns (slightly reduced)
                  const SizedBox(width: 5),

                  /// Right Column — Yes
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset('lib/assets/Arrow 1.png', height: 150),
                            const RotatedBox(
                              quarterTurns: 3,
                              child: Text(
                                "Yes",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () => startNfcScan(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 8,
                            ),
                          ),
                          child: const Text(
                            "Start Near",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
