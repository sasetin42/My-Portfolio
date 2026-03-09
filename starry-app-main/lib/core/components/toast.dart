import 'package:flutter/material.dart';

class ToastService {
  static OverlayEntry? _currentToast;

  static void show(BuildContext context, String message,
      {Duration duration = const Duration(seconds: 2)}) {
    // Remove any existing toast before showing a new one
    _currentToast?.remove();

    final overlay = Overlay.of(context);

    // if (overlay == null) return;

    _currentToast = OverlayEntry(
      builder: (context) => Positioned(
        top: 50, // distance from top
        left: MediaQuery.of(context).size.width * 0.1,
        right: MediaQuery.of(context).size.width * 0.1,
        child: Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  const BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_currentToast!);

    // Remove after delay
    Future.delayed(duration, () {
      _currentToast?.remove();
      _currentToast = null;
    });
  }
}
