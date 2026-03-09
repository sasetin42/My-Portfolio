
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/features/payment/ui/payment_radio_button.dart';
import 'package:starry_app/core/utils/text.dart';

Future<void> showPaymentMethodDialog({
  required BuildContext context,
  required VoidCallback onContinue,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const TitleTextUtil(
                    text: "Select Payment Method",
                    size: TitleSize.medium,
                    fontWeight: FontWeight.bold,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 6),

                  BodyTextUtil(
                    text: "Choose a provide to process your \npayment securely.",
                    size: BodySize.medium,
                    textColor: Colors.grey.shade500,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 24),
                  const PaymentRadioButton(),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          // Navigator.pop(context);
                          context.pop();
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
                          text: 'Cancel',
                          textColor: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 12),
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
                          text: 'Continue',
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
