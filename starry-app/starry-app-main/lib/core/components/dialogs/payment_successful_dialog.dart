import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

Future<void> showPaymentSuccessful({
  required BuildContext context,
  required VoidCallback onContinue,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        contentPadding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: double.infinity),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Stack(
          children: [
            // Close button (top-right)
            Positioned(
              top: 2,
              right: 4,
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  const DisplayTextUtil(
                    text: "Payment Successful",
                    size: DisplaySize.medium,
                    fontWeight: FontWeight.bold,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 14),
                  BodyTextUtil(
                    text: "Your payment was successful! You can now continue using application.",
                    size: BodySize.medium,
                    textColor: Colors.grey.shade500,
                    textAlignment: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          onContinue.call();
                          debugPrint('continue');
                        },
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
                          text: 'Go to Dashboard',
                          isOnInverseSurface: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
