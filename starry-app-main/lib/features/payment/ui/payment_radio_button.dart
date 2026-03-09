import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

enum PaymentMethod { debit, paypal }

class PaymentRadioButton extends StatefulWidget {
  const PaymentRadioButton({super.key});

  @override
  State<PaymentRadioButton> createState() => _PaymentRadioButtonState();
}

class _PaymentRadioButtonState extends State<PaymentRadioButton> {
  PaymentMethod? _selectedMethod = PaymentMethod.debit;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<PaymentMethod>(
      onChanged: (value) {
        setState(() {
          _selectedMethod = value;
        });
      },
      groupValue: _selectedMethod,
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() {
              _selectedMethod = PaymentMethod.debit;
            }),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: _selectedMethod == PaymentMethod.debit
                      ? Colors.blue.withAlpha(16)
                      : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: BoxBorder.all(
                  width: 1,
                  color: _selectedMethod == PaymentMethod.debit
                      ? Colors.blue
                      : Colors.grey.shade200,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.credit_card,
                    color: _selectedMethod == PaymentMethod.debit
                        ? Colors.blue
                        : Colors.grey.shade400,
                    size: 20,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleTextUtil(
                          text: "Credit/Debit Card",
                          size: TitleSize.medium,
                          fontWeight: FontWeight.w600,
                          textColor:  _selectedMethod == PaymentMethod.debit
                        ? Colors.blue
                        : Colors.black87,
                        ),
                        BodyTextUtil(
                          text: "Credit/Debit cards via Stripe",
                          size: BodySize.medium,
                          textColor: Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                  Radio<PaymentMethod>(
                    value: PaymentMethod.debit,
                    side: BorderSide(color: Colors.grey.shade300),
                    // backgroundColor: WidgetStatePropertyAll(Colors.red),
                    activeColor: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
         const SizedBox(height: 10,),
          GestureDetector(
            onTap: () => setState(() {
              _selectedMethod = PaymentMethod.paypal;
            }),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: _selectedMethod == PaymentMethod.paypal
                      ? Colors.blue.withAlpha(16)
                      : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: BoxBorder.all(
                  width: 1,
                  color: _selectedMethod == PaymentMethod.paypal
                      ? Colors.blue
                      : Colors.grey.shade200,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.credit_card,
                    color: _selectedMethod == PaymentMethod.paypal
                        ? Colors.blue
                        : Colors.grey.shade400,
                    size: 20,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleTextUtil(
                          text: "Pay with PayPal",
                          size: TitleSize.medium,
                          fontWeight: FontWeight.w600,
                          textColor:  _selectedMethod == PaymentMethod.paypal
                        ? Colors.blue
                        : Colors.black87,
                        ),
                        BodyTextUtil(
                          text: "Pay using your PayPal account",
                          size: BodySize.medium,
                          textColor: Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                  Radio<PaymentMethod>(
                    value: PaymentMethod.paypal,
                    side: BorderSide(color: Colors.grey.shade300),
                    // backgroundColor: WidgetStatePropertyAll(Colors.red),
                    activeColor: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
