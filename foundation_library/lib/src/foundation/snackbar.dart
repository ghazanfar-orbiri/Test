import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum SnackbarType { negative, positive, neutral }

class CommonSnackBar {
  static void showSnackBar({
    required String title,
    String? subtitle,
    required SnackbarType type,
  }) {
    final theme = Get.theme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    Color backgroundColor;
    Color borderColor;
    IconData iconData;
    switch (type) {
      case SnackbarType.negative:
        backgroundColor = colorScheme.error.withOpacity(0.6);
        borderColor = colorScheme.error;
        iconData = Icons.error_outline;
        break;
      case SnackbarType.positive:
        backgroundColor = colorScheme.onTertiary;
        borderColor = colorScheme.tertiary;
        iconData = Icons.check_circle_outline;
        break;
      case SnackbarType.neutral:
        backgroundColor = theme.cardTheme.color ?? colorScheme.surface;
        borderColor =
            theme.inputDecorationTheme.disabledBorder?.borderSide.color ??
                colorScheme.outline;
        iconData = Icons.notifications_outlined;
        break;
    }
    final bool hasSubtitle = subtitle != null && subtitle.isNotEmpty;
    Get.snackbar(
      title,
      subtitle ?? '',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.transparent,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      padding: EdgeInsets.zero,
      duration: const Duration(seconds: 4),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
      snackStyle: SnackStyle.FLOATING,
      maxWidth: 400,
      titleText: const SizedBox.shrink(),
      messageText: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.32),
              offset: const Offset(0, 4),
              blurRadius: 48,
              spreadRadius: 8,
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: hasSubtitle
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            // Icon
            Icon(
              iconData,
              color: borderColor,
              size: 32,
            ),
            const SizedBox(width: 16),
            // Text content
            Expanded(
              child: hasSubtitle
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subtitle,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    )
                  : Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        title,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Convenience methods
  static void showNegative({
    required String title,
    String? subtitle,
  }) {
    showSnackBar(
      title: title,
      subtitle: subtitle,
      type: SnackbarType.negative,
    );
  }

  static void showPositive({
    required String title,
    String? subtitle,
  }) {
    showSnackBar(
      title: title,
      subtitle: subtitle,
      type: SnackbarType.positive,
    );
  }

  static void showNeutral({
    required String title,
    String? subtitle,
  }) {
    showSnackBar(
      title: title,
      subtitle: subtitle,
      type: SnackbarType.neutral,
    );
  }
}
