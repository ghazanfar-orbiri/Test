import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingElevatedButton extends StatelessWidget {
  final Future<void> Function()? onPressed;
  final String text;
  final IconData? icon;
  final String? iconImage;
  final Color? iconColor;
  final Color? textColor;
  final FontWeight? fontWeight;
  final RxBool? isLoading;
  final ButtonStyle? style;
  final bool isOutlined;
  final double? fontSize;
  final double iconSize;
  final double spacing;

  const LoadingElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.iconImage,
    this.iconColor,
    this.textColor,
    this.fontWeight,
    this.isLoading,
    this.style,
    this.isOutlined = false,
    this.fontSize,
    this.iconSize = 24.0,
    this.spacing = 12.0,
  });

  Widget _buildIcon() {
    if (iconImage != null) {
      return Image.asset(
        iconImage!,
        width: iconSize,
        height: iconSize,
      );
    } else if (icon != null) {
      return Icon(
        icon,
        size: iconSize,
        color: iconColor,
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildContent(bool loading, BuildContext context) {
    if (loading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            isOutlined ? Theme.of(context).colorScheme.primary : Colors.white,
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (iconImage != null || icon != null) ...[
          _buildIcon(),
          SizedBox(width: spacing),
        ],
        Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: fontWeight ?? FontWeight.w600,
            fontSize: fontSize ?? 16,
          ),
        ),
      ],
    );
  }

  
  Widget _buildButton(BuildContext context, bool loading) {
    final isDisabled = onPressed == null || loading;

    if (isOutlined) {
      return OutlinedButton(
        onPressed: isDisabled
            ? null
            : () async {
                if (isLoading != null) {
                  isLoading!.value = true;
                }
                try {
                  await onPressed!();
                } catch (e) {
                  print("Exception in button: $e");
                } finally {
                  if (isLoading != null) {
                    isLoading!.value = false;
                  }
                }
              },
        style: style ??
            OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              side: BorderSide(
                color: isDisabled
                    ? Colors.grey.shade300
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
        child: _buildContent(loading, context),
      );
    }

    return ElevatedButton(
      onPressed: isDisabled
          ? null
          : () async {
              if (isLoading != null) {
                isLoading!.value = true;
              }
              try {
                await onPressed!();
              } catch (e) {
                print("Exception in button: $e");
              } finally {
                if (isLoading != null) {
                  isLoading!.value = false;
                }
              }
            },
      style: style ??
          ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
          ),
      child: _buildContent(loading, context),
    );
  }

  @override
  Widget build(BuildContext context) {
   if (isLoading != null) {
      return Obx(() {
        final loading = isLoading!.value;
        return _buildButton(context, loading);
      });
    }

    return _buildButton(context, false);
  }
}