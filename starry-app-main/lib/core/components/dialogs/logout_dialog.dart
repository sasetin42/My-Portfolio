import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

Future<void> showLogoutDialog({
  required BuildContext context,
  required VoidCallback onLogout,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Stack(
          children: [
            // Close button (top-right)
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.grey.shade100),
                ),
                icon: const Icon(Icons.close, size: 18),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            // Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.warning_rounded,
                    size: 60,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 16),

                  const DisplayTextUtil(
                    text: "Sign Out",
                    size: DisplaySize.medium,
                    fontWeight: FontWeight.bold,
                    textAlignment: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  BodyTextUtil(
                    text:
                        "Are you sure you would like to sign out of your account?",
                    size: BodySize.medium,
                    textColor: Colors.grey.shade500,
                    textAlignment: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          // Navigator.pop(context);
                          onLogout();
                        },
                        style: ButtonStyle(
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          side: WidgetStatePropertyAll(
                            BorderSide(width: 1, color: Colors.grey.shade300),
                          ),
                        ),
                        child: const LabelTextUtil(
                          text: 'Sign Out',
                          textColor: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: ButtonStyle(
                          padding: const WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                          ),
                          backgroundColor: const WidgetStatePropertyAll(Colors.blue),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        child: const LabelTextUtil(
                          text: 'Cancel',
                          isOnInverseSurface: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
