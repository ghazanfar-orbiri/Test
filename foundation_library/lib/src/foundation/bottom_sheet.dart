/// Generic bottom sheet helpers
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CommonBottomSheet {
  static Future<T?> show<T>({
    required List<Widget> body,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isFullHeight = false,
    double? customHeight,
  }) {
    final bool needsScrollControl = isFullHeight || customHeight != null;

    return Get.bottomSheet<T>(
      CommonBottomSheetContent(
        body: body,
        isDismissible: isDismissible,
        isFullHeight: isFullHeight,
        customHeight: customHeight,
      ),
      isDismissible: isDismissible,
      enableDrag: enableDrag && isDismissible,
      isScrollControlled: needsScrollControl,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
    );
  }
}

class CommonBottomSheetContent extends StatelessWidget {
  final List<Widget> body;
  final bool isDismissible;
  final bool isFullHeight;
  final double? customHeight;

  const CommonBottomSheetContent({
    super.key,
    required this.body,
    required this.isDismissible,
    this.isFullHeight = false,
    this.customHeight,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    double? containerHeight;
    if (isFullHeight) {
      containerHeight = mediaQuery.size.height * 0.92;
    } else if (customHeight != null) {
      containerHeight = customHeight;
    }

    return Container(
      height: containerHeight,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize:
            containerHeight != null ? MainAxisSize.max : MainAxisSize.min,
        children: [
          _buildDragHandle(context),
          containerHeight != null
              ? Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...body,
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...body,
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildDragHandle(BuildContext context) {
    if (isDismissible) {
      return GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      );
    } else {
      return const SizedBox(height: 16);
    }
  }
}
