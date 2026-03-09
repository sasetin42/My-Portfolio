
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OTPTextField extends StatefulWidget {
  final Function(String) onCompleted;
  final int length;

  const OTPTextField({
    super.key,
    required this.onCompleted,
    this.length = 4,
  });

  @override
  State<OTPTextField> createState() => _OTPTextFieldState();
}

class _OTPTextFieldState extends State<OTPTextField> {
  late TextEditingController _mainController;
  late FocusNode _mainFocusNode;
  List<String> _otpDigits = [];

  @override
  void initState() {
    super.initState();
    _otpDigits = List.filled(widget.length, '');
    _mainController = TextEditingController();
    _mainFocusNode = FocusNode();

    // Auto-focus when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mainFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _mainFocusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    // Remove non-digits
    String digits = value.replaceAll(RegExp(r'\D'), '');
    
    // Limit to max length
    if (digits.length > widget.length) {
      digits = digits.substring(0, widget.length);
    }

    setState(() {
      // Fill the digits array
      for (int i = 0; i < widget.length; i++) {
        _otpDigits[i] = i < digits.length ? digits[i] : '';
      }
    });

    // Update the controller without triggering onChanged again
    if (_mainController.text != digits) {
      _mainController.value = TextEditingValue(
        text: digits,
        selection: TextSelection.collapsed(offset: digits.length),
      );
    }

    // Check if complete
    if (digits.length == widget.length) {
      widget.onCompleted(digits);
      // Optional: unfocus keyboard when complete
      // _mainFocusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Re-focus when tapping anywhere on the OTP fields
        _mainFocusNode.requestFocus();
      },
      child: Stack(
        children: [
          // Invisible text field that captures all input
          Opacity(
            opacity: 0.0,
            child: TextField(
              controller: _mainController,
              focusNode: _mainFocusNode,
              keyboardType: TextInputType.number,
              maxLength: widget.length,
              onChanged: _onChanged,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
          ),
          // Visible OTP boxes
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              widget.length,
              (index) => _buildOTPBox(index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOTPBox(int index) {
    // bool hasDigit = _otpDigits[index].isNotEmpty;
    bool isCurrent = _otpDigits.join().length == index && _mainFocusNode.hasFocus;

    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(
          color: isCurrent ? Colors.blue : Colors.grey,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          _otpDigits[index],
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}