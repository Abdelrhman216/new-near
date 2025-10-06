import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';

/// ******************** NfcScanUtility ********************
/// Purpose       : Handles the complete NFC scanning process.
/// Description   : Provides functions to start NFC scanning, show
///                 animated popups, and detect tags gracefully.
/// Usage         : Called from buttons or screens (e.g., "Start Near").
/// Author        : Abdelrahman
/// ****************************************************

// Function to start scanning NFC tags
Future<void> startNfcScan(BuildContext context) async {
  // Show scanning popup
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Text(
        "Scanning NFC",
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            "Hold your card near the phone...",
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
          ),
        ],
      ),
    ),
  );

  try {
    // Check NFC availability
    bool isAvailable = await NfcManager.instance.isAvailable();

    // If NFC is not supported, show custom popup
    if (!isAvailable) {
      Navigator.pop(context);
      _showAnimatedPopup(context);
      return;
    }

    // Start NFC session
    NfcManager.instance.startSession(
      pollingOptions: {
        NfcPollingOption.iso14443,
        NfcPollingOption.iso15693,
        NfcPollingOption.iso18092,
      },
      onDiscovered: (NfcTag tag) async {
        Navigator.pop(context);
        final message = "Tag detected";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Theme.of(context).colorScheme.surface,
            content: Text(
              message,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
        try {
          await NfcManager.instance.stopSession();
        } catch (_) {}
      },
    );
  } catch (e) {
    // Handle any unexpected errors and invalidate NFC session if active
    try {
      await NfcManager.instance.stopSession();
    } catch (_) {}
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.grey[900],
        content: Text("Error: $e", style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}

// Animated popup shown when NFC is not supported
void _showAnimatedPopup(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: '',
    transitionDuration: const Duration(milliseconds: 450),
    pageBuilder: (context, animation1, animation2) {
      return const SizedBox.shrink();
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final bgColor = isDark ? Colors.black : Colors.white;
      final textColor = isDark ? Colors.white : Colors.black87;
      final iconColor = isDark ? Colors.white70 : Colors.black54;

      return ScaleTransition(
        scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        child: Opacity(
          opacity: animation.value,
          child: Center(
            child: AlertDialog(
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                "NFC Not Supported",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _AnimatedIcon(iconColor: iconColor),
                  const SizedBox(height: 16),
                  Text(
                    "This device doesn’t support NFC.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor.withOpacity(0.8),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

// Animated NFC icon (pulsing effect)
class _AnimatedIcon extends StatefulWidget {
  final Color? iconColor;
  const _AnimatedIcon({this.iconColor});

  @override
  State<_AnimatedIcon> createState() => _AnimatedIconState();
}

class _AnimatedIconState extends State<_AnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Animation for pulsing the icon
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(
        begin: 0.8,
        end: 0.7,
      ).chain(CurveTween(curve: Curves.easeInOut)).animate(_controller),
      child: Icon(Icons.nfc_rounded, size: 60, color: widget.iconColor),
    );
  }
}
