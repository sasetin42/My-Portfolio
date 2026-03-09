import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/dialogs/payment_verification_otp.dart';
import 'package:starry_app/core/utils/text.dart';

Future<void> showPaymentTransactionDetailsDialog({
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
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    const TitleTextUtil(
                      text: "Payment Transaction Details",
                      size: TitleSize.medium,
                      fontWeight: FontWeight.bold,
                      textAlignment: TextAlign.start,
                    ),
                    const SizedBox(height: 6),

                    BodyTextUtil(
                      text: "Total Due: 1000",
                      size: BodySize.medium,
                      textColor: Colors.grey.shade500,
                      textAlignment: TextAlign.start,
                    ),
                    const SizedBox(height: 24),
                    TitleTextUtil(
                      text: "Card Number",
                      size: TitleSize.small,
                      fontWeight: FontWeight.normal,
                      textAlignment: TextAlign.start,
                      textColor: Colors.grey.shade500,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(enablePrefix: true),
                    const SizedBox(height: 24),
                    
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleTextUtil(
                                text: "Expired",
                                size: TitleSize.small,
                                fontWeight: FontWeight.normal,
                                textAlignment: TextAlign.start,
                                textColor: Colors.grey.shade500,
                              ),
                              const SizedBox(height: 10),
                              _buildTextField(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleTextUtil(
                                text: "CVV",
                                size: TitleSize.small,
                                fontWeight: FontWeight.normal,
                                textAlignment: TextAlign.start,
                                textColor: Colors.grey.shade500,
                              ),
                              const SizedBox(height: 10),
                              _buildTextField(),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    TitleTextUtil(
                      text: "Cardholder Name",
                      size: TitleSize.small,
                      fontWeight: FontWeight.normal,
                      textAlignment: TextAlign.start,
                      textColor: Colors.grey.shade500,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Checkbox(
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          value: true,
                          onChanged: (value) {},
                          checkColor: Colors.white,
                          activeColor: Colors.blue,
                        ),
                        BodyTextUtil(
                          text: "Save your Bank Account",
                          size: BodySize.medium,
                          textColor: Colors.grey.shade500,
                          textAlignment: TextAlign.start,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TitleTextUtil(
                      text: "Email address",
                      size: TitleSize.small,
                      fontWeight: FontWeight.normal,
                      textAlignment: TextAlign.start,
                      textColor: Colors.grey.shade500,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withAlpha(10),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const BodyTextUtil(
                        text:
                            "Will sent invoice for your email. You can see it after the transaction is successful",
                        size: BodySize.small,
                        textColor: Colors.blue,
                      ),
                    ),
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
                            showPaymentVerification(context: context, onContinue: (){});    
                            
                          },
                          style: ButtonStyle(
                            padding: const WidgetStatePropertyAll(
                              EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                            ),
                            backgroundColor: const WidgetStatePropertyAll(
                              Colors.blue,
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          child: const LabelTextUtil(
                            text: 'Proceed',
                            isOnInverseSurface: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

TextFormField _buildTextField({
  String? hinText,
  Widget? prefixIcon,
  bool enablePrefix = false,
}) {
  return TextFormField(
    keyboardType: TextInputType.text,
    decoration: InputDecoration(
      hintText: hinText ?? '',
      isDense: true,
      prefixIcon: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: enablePrefix
            ? prefixIcon ??
                  const Icon(Icons.credit_card, color: Colors.grey, size: 20)
            : const SizedBox.shrink(),
      ),
      prefixIconConstraints: const BoxConstraints(minHeight: 0, minWidth: 0),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.blue, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
    ),
  );
}
