import 'package:flutter/material.dart';
import '../app_export.dart';

enum SnackbarType { error, success }

class AppSnackbar {
  void showCustomSnackbar(String message, SnackbarType type) {
    final isError = type == SnackbarType.error;
    final icon = Icon(
      isError ? Icons.error : Icons.check_circle,
      color: isError ? appTheme.colorDC262D : appTheme.color16A34A,
      size: 24,
    );

    Get.snackbar(
      "",
      "",
      backgroundColor: appTheme.white,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      titleText: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isError ? appTheme.colorDC262D : appTheme.color16A34A,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      messageText: const SizedBox(),
    );
  }

  void showError(String message) {
    showCustomSnackbar(message, SnackbarType.error);
  }

  void showSuccess(String message) {
    showCustomSnackbar(message, SnackbarType.success);
  }
}
