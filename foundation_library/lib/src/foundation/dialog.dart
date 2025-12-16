/// Reusable permission/confirmation dialog
import 'package:flutter/cupertino.dart';
import 'package:foundation_library/foundation_library.dart';

class CommonPermissionDialog extends StatelessWidget {
  final String title;
  final String description;
  final String? cancelButtonText;
  final String confirmButtonText;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final Color? cancelButtonColor;
  final Color? confirmButtonColor;

  const CommonPermissionDialog({
    super.key,
    required this.title,
    required this.description,
    this.cancelButtonText,
    required this.confirmButtonText,
    this.onCancel,
    this.onConfirm,
    this.cancelButtonColor,
    this.confirmButtonColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CupertinoAlertDialog(
      title: Text(title, style: theme.textTheme.headlineMedium),
      content: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Text(
          description,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w400),
        ),
      ),
      actions: [
        CupertinoDialogAction(
          onPressed: onCancel ?? () => Get.back(),
          child: Text(
            cancelButtonText ?? 'general_cancel'.tr,
            style: TextStyle(
              color: cancelButtonColor ??
                  (theme.brightness == Brightness.dark
                      ? CupertinoColors.systemBlue
                      : CupertinoColors.activeBlue),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        CupertinoDialogAction(
          onPressed: onConfirm ?? () => Get.back(),
          child: Text(
            confirmButtonText,
            style: TextStyle(
              color: confirmButtonColor ??
                  (theme.brightness == Brightness.dark
                      ? CupertinoColors.systemRed
                      : CupertinoColors.destructiveRed),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  static Future<void> show({
    required String title,
    required String description,
    String? cancelButtonText,
    required String confirmButtonText,
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
    Color? cancelButtonColor,
    Color? confirmButtonColor,
  }) {
    return Get.dialog(
      CommonPermissionDialog(
        title: title,
        description: description,
        cancelButtonText: cancelButtonText,
        confirmButtonText: confirmButtonText,
        onCancel: onCancel,
        onConfirm: onConfirm,
        cancelButtonColor: cancelButtonColor,
        confirmButtonColor: confirmButtonColor,
      ),
      barrierDismissible: false,
    );
  }
}
