import 'dart:async';
import 'package:flutter/material.dart';

class ResendCodeWidget extends StatefulWidget {
  final int cooldownSeconds;
  final VoidCallback onResend;

  const ResendCodeWidget({
    super.key,
    required this.cooldownSeconds,
    required this.onResend,
  });

  @override
  ResendCodeWidgetState createState() => ResendCodeWidgetState();
}

class ResendCodeWidgetState extends State<ResendCodeWidget> {
  int _secondsRemaining = 0;
  Timer? _timer;

  /// 🔑 Called by parent when resend is SUCCESSFUL
  void startCountdown() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = widget.cooldownSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = _secondsRemaining ~/ 60;
    final seconds = _secondsRemaining % 60;
    final isCountingDown = _secondsRemaining > 0;

    return Column(
      children: [
        const Text(
          "Didn’t receive a code?",
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 4),
        isCountingDown
            ? Text(
                "Resend available in "
                "${minutes.toString().padLeft(2, '0')}:"
                "${seconds.toString().padLeft(2, '0')}",
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              )
            : GestureDetector(
                onTap: widget.onResend,
                child: Text(
                  "Resend Code",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    decoration: TextDecoration.underline,
                    fontSize: 16,
                  ),
                ),
              ),
      ],
    );
  }
}
