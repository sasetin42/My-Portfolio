import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/dialogs/success_dialog.dart';
import 'package:starry_app/core/logger/logger.dart';

class DialogService {
  // Singleton pattern
  static final DialogService _instance = DialogService._internal();
  factory DialogService() => _instance;
  DialogService._internal();

  

  // Navigator key - initialized from main app
  late GlobalKey<NavigatorState> _navigatorKey;

  // Track active dialogs with unique IDs
  final Map<String, bool> _activeDialogs = {};

  // Initialize the service with navigator key
  void init(GlobalKey<NavigatorState> key) {
    _navigatorKey = key;
    appLogger.i('DialogService initialized');
    debugPrint("DialogService initialized");
  }

  BuildContext? get _context => _navigatorKey.currentContext;

  // ============================================
  // CORE DIALOG METHOD
  // ============================================

  /// Base method for showing dialogs
  Future<T?> show<T>({
    required Widget dialog,
    bool disableSystemBack = false,
    bool dismissible = false,
    String? dialogId,
    bool useRootNavigator = true,
  }) async {
    if (_context == null) {
      debugPrint('Cannot show dialog - context is null');
      return null;
    }

    final id = dialogId ?? DateTime.now().millisecondsSinceEpoch.toString();
    _activeDialogs[id] = true;

    debugPrint('Showing dialog: $id');
    debugPrint('active dialogs: $_activeDialogs');

    try {
      final result = await showDialog<T>(
        context: _context!,
        barrierDismissible: dismissible,
        useRootNavigator: useRootNavigator,
        builder: (_) => PopScope(canPop: !disableSystemBack, child: dialog),
      );
      return result;
    } finally {
      _activeDialogs.remove(id);
      debugPrint('Dialog closed: $id');
    }
  }

  // ============================================
  // LOADING DIALOGS
  // ============================================

  /// Show loading dialog (non-blocking)
  void showLoadingDialog() {
    if (_context == null) {
      appLogger.w('Cannot show loading dialog - context is null');
      return;
    }

    appLogger.i('Showing loading dialog');

    show(
      disableSystemBack: true,
      dismissible: false,
      dialogId: 'loading',
      dialog: Center(
        child: Material(
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(AnimationsApp.loading, height: 160, width: 160),
            ],
          ),
        ),
      ),
    ).ignore(); // Ignore the future since we don't await
  }

  /// Close loading dialog
  Future<void> closeLoadingDialog({Function? onClose}) async {
    if (_activeDialogs.containsKey('loading')) {
      appLogger.i('Closing loading dialog');
      _closeDialog();
      onClose?.call();
      // Small delay to ensure dialog closes smoothly
      await Future.delayed(const Duration(milliseconds: 100));
    }
  }

  // ============================================
  // SUCCESS DIALOG
  // ============================================

  /// Show success dialog with animation
  Future<void> showSuccessDialog({VoidCallback? onFinished}) async {
    appLogger.i('Showing success dialog');

    await show(
      disableSystemBack: true,
      dismissible: false,
      dialogId: 'success',
      dialog: SuccessAnimation(
        onFinished: () {
          _closeDialog();
          onFinished?.call();
        },
      ),
    );
  }

  // ============================================
  // CONFIRMATION DIALOGS
  // ============================================

  /// Show confirmation/abort dialog
  Future<bool> showConfirmationDialog({
    required String message,
    String? title,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    bool isDangerous = false,
  }) async {
    appLogger.i('Showing confirmation dialog');

    final result = await show<bool>(
      dismissible: true,
      dialog: AlertDialog(
        title: title != null ? Text(title) : null,
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => _closeDialog(false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => _closeDialog(true),
            style: isDangerous
                ? ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  )
                : null,
            child: Text(confirmText),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  /// Show simple alert dialog
  Future<void> showAlertDialog({
    required String message,
    String? title,
    String buttonText = "OK",
  }) async {
    appLogger.i('Showing alert dialog');

    await show(
      dismissible: true,
      dialog: AlertDialog(
        title: title != null ? Text(title) : null,
        content: Text(message),
        actions: [
          ElevatedButton(
            onPressed: () => _closeDialog(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }

  // ============================================
  // FULL SCREEN DIALOG
  // ============================================

  /// Show full screen dialog with custom transition
  Future<T?> showFullScreenDialog<T>({
    Widget? child,
    bool disableSystemBack = false,
    Duration transitionDuration = const Duration(milliseconds: 300),
    Function? onFinished
  }) async {
    if (_context == null) {
      appLogger.w('Cannot show full screen dialog - context is null');
      return null;
    }

    appLogger.i('Showing full screen dialog');

    final id = 'fullscreen_${DateTime.now().millisecondsSinceEpoch}';
    _activeDialogs[id] = true;

    try {
      final result = await showGeneralDialog<T>(
        context: _context!,
        barrierDismissible: true,
        useRootNavigator: true,
        barrierLabel: "Dismiss",
        transitionDuration: transitionDuration,
        pageBuilder: (context, animation, secondaryAnimation) {
          return PopScope(
            canPop: !disableSystemBack,
            child: SafeArea(
              child: Material(
                color: Colors.white,
                child: FadeTransition(
                  opacity: animation,
                  child: Center(
                    child: child ?? Lottie.asset(AnimationsApp.paperPlane),
                  ),
                ),
              ),
            ),
          );
        },
      );
      return result;
    } finally {
      _activeDialogs.remove(id);
      onFinished?.call();
      appLogger.i('Full screen dialog closed: $id');
    }
  }

  // ============================================
  // CUSTOM DIALOG
  // ============================================

  /// Show custom dialog with builder pattern
  Future<T?> showCustomDialog<T>({
    required Widget Function(BuildContext, void Function(T?)) builder,
    bool dismissible = true,
    bool disableSystemBack = false,
  }) async {
    if (_context == null) {
      appLogger.w('Cannot show custom dialog - context is null');
      return null;
    }

    appLogger.i('Showing custom dialog');

    return await show<T>(
      dismissible: dismissible,
      disableSystemBack: disableSystemBack,
      dialog: Builder(
        builder: (context) {
          void closeWithResult(T? result) {
            Navigator.of(context, rootNavigator: true).pop(result);
          }

          return builder(context, closeWithResult);
        },
      ),
    );
  }

  // ============================================
  // DIALOG MANAGEMENT
  // ============================================

  /// Close the topmost dialog
  void _closeDialog([dynamic result]) {
    if (_context == null) return;

    final navigator = Navigator.of(_context!, rootNavigator: true);
    if (navigator.mounted && navigator.canPop()) {
      navigator.pop(result);
    }
  }

  /// Close dialog with context (for legacy compatibility)
  void close(BuildContext context, [dynamic result]) {
    final navigator = Navigator.of(context, rootNavigator: true);
    if (navigator.mounted && navigator.canPop()) {
      appLogger.i('Closing dialog via context');
      navigator.pop(result);
    }
  }

  /// Close specific dialog by ID
  Future<void> closeDialog([String? dialogId]) async {
    if (dialogId != null && _activeDialogs.containsKey(dialogId)) {
      appLogger.i('Closing dialog: $dialogId');
      _closeDialog();
      _activeDialogs.remove(dialogId);
    } else {
      appLogger.i('Closing topmost dialog');
      _closeDialog();
    }
  }

  /// Close all dialogs
  void closeAllDialogs() {
    if (_context == null) return;

    final navigator = Navigator.of(_context!, rootNavigator: true);
    appLogger.i('Closing all dialogs (${_activeDialogs.length})');

    while (_activeDialogs.isNotEmpty && navigator.canPop()) {
      navigator.pop();
      _activeDialogs.remove(_activeDialogs.keys.first);
    }
  }

  /// Check if any dialog is showing
  bool get isDialogShowing => _activeDialogs.isNotEmpty;

  /// Check if specific dialog is showing
  bool isDialogActive(String dialogId) => _activeDialogs.containsKey(dialogId);

  /// Get count of active dialogs
  int get activeDialogCount => _activeDialogs.length;
}

// ============================================
// CONVENIENCE FUNCTIONS (Optional - for backward compatibility)
// ============================================

/// Show loading dialog
void showLoadingDialog() {
  DialogService().showLoadingDialog();
}

/// Close loading dialog
Future<void> closeLoadingDialog() async {
  await DialogService().closeLoadingDialog();
}

/// Show success dialog
Future<void> showSuccessDialog({VoidCallback? onFinished}) async {
  await DialogService().showSuccessDialog(onFinished: onFinished);
}

/// Show abort/confirmation dialog
Future<bool> showAbortDialog({
  required String message,
  String? title,
  String confirmText = "Confirm",
  String cancelText = "Cancel",
  bool isDangerous = false,
}) async {
  return await DialogService().showConfirmationDialog(
    message: message,
    title: title,
    confirmText: confirmText,
    cancelText: cancelText,
    isDangerous: isDangerous,
  );
}

/// Show alert dialog
Future<void> showAlertDialog({
  required String message,
  String? title,
  String buttonText = "OK",
}) async {
  await DialogService().showAlertDialog(
    message: message,
    title: title,
    buttonText: buttonText,
  );
}
