import 'package:flutter/material.dart';

class SnackBarUtil {
  /// Show a basic snackbar
  static void show(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.black87,
    Duration duration = const Duration(seconds: 3),
    IconData? icon,
  }) {
    final snackBar = SnackBar(
      duration: duration,
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      content: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );

    // Remove current snackbar before showing a new one
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  /// Shortcut for success snackbar
  static void showSuccess(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.green[600]!,
      icon: Icons.check_circle,
    );
  }

  /// Shortcut for error snackbar
  static void showError(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.red[600]!,
      icon: Icons.error,
    );
  }

  /// Shortcut for info snackbar
  static void showInfo(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.blue[600]!,
      icon: Icons.info,
    );
  }
}
