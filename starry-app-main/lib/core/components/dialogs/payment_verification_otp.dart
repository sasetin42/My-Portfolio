import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/dialogs/otp_textfield.dart';
import 'package:starry_app/core/components/dialogs/payment_successful_dialog.dart';
import 'package:starry_app/core/components/dialogs/resend_otp_button.dart';
import 'package:starry_app/core/utils/text.dart';

Future<void> showPaymentVerification({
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
                  const SizedBox(height: 10),
                  const TitleTextUtil(
                    text: "Enter Code OTP",
                    size: TitleSize.large,
                    fontWeight: FontWeight.bold,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 6),
                  BodyTextUtil(
                    text: "A verification code has been sent to your phone",
                    size: BodySize.medium,
                    textColor: Colors.grey.shade500,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 24),
                  const BodyTextUtil(
                    text: "+63 9123456789",
                    size: BodySize.medium,
                    textColor: Colors.black87,
                    fontWeight: FontWeight.w700,
                    textAlignment: TextAlign.start,
                  ),
                  const SizedBox(height: 24),
                  OTPTextField(onCompleted: (value) => debugPrint(value)),
                  const SizedBox(height: 24),
                  ResendOTPButton(onResend: () {}),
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
                          debugPrint('verifyinnng');
                          context.pop();
                          showPaymentSuccessful(
                            context: context,
                            onContinue: () {},
                          );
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
                          text: 'Verify',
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
