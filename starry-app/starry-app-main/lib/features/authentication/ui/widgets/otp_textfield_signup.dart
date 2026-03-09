import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OTPTextFieldSignup extends StatefulWidget {
  final Function(String) onCompleted;
  final Function(String)? onChanged; // Added onChanged
  final int length;
  final bool isError; // Added to highlight red if server returns 422/error

  const OTPTextFieldSignup({
    super.key,
    required this.onCompleted,
    this.onChanged,
    this.length = 4,
    this.isError = false,
  });

  @override
  State<OTPTextFieldSignup> createState() => _OTPTextFieldSignupState();
}

class _OTPTextFieldSignupState extends State<OTPTextFieldSignup> {
  late TextEditingController _mainController;
  late FocusNode _mainFocusNode;
  List<String> _otpDigits = [];

  @override
  void initState() {
    super.initState();
    _otpDigits = List.filled(widget.length, '');
    _mainController = TextEditingController();
    _mainFocusNode = FocusNode();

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

  void _handleInputChange(String value) {
    // Only allow numbers
    String digits = value.replaceAll(RegExp(r'\D'), '');
    
    if (digits.length > widget.length) {
      digits = digits.substring(0, widget.length);
    }

    setState(() {
      for (int i = 0; i < widget.length; i++) {
        _otpDigits[i] = i < digits.length ? digits[i] : '';
      }
    });

    // Notify parent of partial change
    if (widget.onChanged != null) {
      widget.onChanged!(digits);
    }

    // Notify parent of completion
    if (digits.length == widget.length) {
      widget.onCompleted(digits);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Ensure the keyboard stays up or reappears on tap
        if (!_mainFocusNode.hasFocus) {
          _mainFocusNode.requestFocus();
        }
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Hidden TextField: Keep it enabled so users can modify after error
          SizedBox(
            width: 0,
            height: 0,
            child: TextField(
              controller: _mainController,
              focusNode: _mainFocusNode,
              keyboardType: TextInputType.number,
              showCursor: false,
              enableInteractiveSelection: false,
              onChanged: _handleInputChange,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(widget.length),
              ],
              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
            ),
          ),
          // Visual Display
          // Wrap replaces Row for better responsiveness
        Wrap(
          alignment: WrapAlignment.center, // Centers the group of boxes
          runAlignment: WrapAlignment.center,
          spacing: 12.0, // Horizontal gap between boxes
          runSpacing: 12.0, // Vertical gap if it wraps to a new line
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
    String text = _otpDigits[index];
    int currentInputLength = _otpDigits.join().length;
    
    // Logic for highlighting the active box
    bool isFocused = _mainFocusNode.hasFocus;
    bool isCurrentBox = index == currentInputLength || (index == widget.length - 1 && currentInputLength == widget.length);
    bool shouldHighlight = isFocused && isCurrentBox;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 40,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: widget.isError 
              ? Colors.red               // Error from server
              : (shouldHighlight ? Colors.blue : Colors.grey.shade300),
          width: shouldHighlight ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: shouldHighlight 
            ? [BoxShadow(color: Colors.blue.withAlpha(10), blurRadius: 4, spreadRadius: 1)] 
            : [],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: widget.isError ? Colors.red : Colors.black87,
          ),
        ),
      ),
    );
  }
}