import 'package:flutter/material.dart';
import 'package:shopsy_pocketfm/core/themes/app_text.dart';

class CustomSnackbar {
  static void show({
    required BuildContext context,
    required String message,
    EdgeInsets? margin,
  }) {
    final ThemeData themeData = Theme.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        margin: margin,
        backgroundColor: themeData.colorScheme.surface,
        content: AppText(message, type: AppTextType.bodyMedium),
        behavior: SnackBarBehavior.floating, // Optional: makes it float
        duration: const Duration(seconds: 3), // Optional: adjust as needed
      ),
    );
  }
}
