import 'package:flutter/material.dart';
import 'dart:async';

import 'package:starry_app/core/utils/text.dart';

class ResendOTPButton extends StatefulWidget {
  final VoidCallback onResend;
  final int waitTime; // in seconds

  const ResendOTPButton({
    super.key,
    required this.onResend,
    this.waitTime = 60, // default 60 seconds
  });

  @override
  State<ResendOTPButton> createState() => _ResendOTPButtonState();
}

class _ResendOTPButtonState extends State<ResendOTPButton> {
  Timer? _timer;
  int _secondsRemaining = 0;
  bool _canResend = true;

  @override
  void initState() {
    super.initState();
    // Start the timer immediately when widget loads
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _secondsRemaining = widget.waitTime;
      _canResend = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _canResend = true;
          _timer?.cancel();
        }
      });
    });
  }

  void _handleResend() {
    if (_canResend) {
      widget.onResend();
      _startTimer();
    }
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: _canResend ? _handleResend : null,
      child: LabelTextUtil(
        text: _canResend
            ? 'Resend OTP'
            : 'Resend OTP in ${_formatTime(_secondsRemaining)}',
        textColor: _canResend ? Colors.blue : Colors.grey,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
