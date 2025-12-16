/// Design system buttons and variants
import 'package:flutter/material.dart';

/// Enum defining the different button sizes
enum ButtonSize {
  small,
  medium,
  large,
}

/// Enum defining the different button variants
enum ButtonVariant {
  primary,
  secondary,
  disabled,
  warning,
  destructive,
  positive,
  active,
}

/// Extension to get height values for button sizes
extension ButtonSizeExtension on ButtonSize {
  double get height {
    switch (this) {
      case ButtonSize.small:
        return 24.0;
      case ButtonSize.medium:
        return 40.0;
      case ButtonSize.large:
        return 56.0;
    }
  }

  double get fontSize {
    switch (this) {
      case ButtonSize.small:
        return 12.0;
      case ButtonSize.medium:
        return 14.0;
      case ButtonSize.large:
        return 14.0;
    }
  }

  FontWeight get fontWeight {
    switch (this) {
      case ButtonSize.small:
        return FontWeight.w400; // regular
      case ButtonSize.medium:
        return FontWeight.w600; // semibold
      case ButtonSize.large:
        return FontWeight.w700; // bold
    }
  }
}

/// Extension to get color values for button variants from theme
extension ButtonVariantExtension on ButtonVariant {
  Color getBackgroundColor(BuildContext context) {
    final theme = Theme.of(context);
    switch (this) {
      case ButtonVariant.primary:
        return theme.colorScheme.secondary; 
      case ButtonVariant.secondary:
        return Colors.transparent;
      case ButtonVariant.disabled:
        return theme.disabledColor; // Light gray
      case ButtonVariant.warning:
        return theme.colorScheme.errorContainer; // Orange/Yellow
      case ButtonVariant.destructive:
        return theme.colorScheme.error; // Red (0xFFF50A68)
      case ButtonVariant.positive:
        return theme.colorScheme.tertiary; // Green (0xFF0AF5A6)
      case ButtonVariant.active:
        return theme.colorScheme.primary; // Blue (0xFF0066FF)
    }
  }

  Color getTextColor(BuildContext context) {
    final theme = Theme.of(context);
    switch (this) {
      case ButtonVariant.primary:
        return theme.colorScheme.onPrimary; // White
      case ButtonVariant.secondary:
        return theme.colorScheme.secondary; // Purple text
      case ButtonVariant.disabled:
        return theme.disabledColor; // Gray text
      case ButtonVariant.warning:
        return theme.colorScheme.onPrimary; // White
      case ButtonVariant.destructive:
        return theme.colorScheme.onError; // White
      case ButtonVariant.positive:
        return theme.colorScheme.onPrimary; // White
      case ButtonVariant.active:
        return theme.colorScheme.onPrimary; // White
    }
  }

  Color? getBorderColor(BuildContext context) {
    final theme = Theme.of(context);
    switch (this) {
      case ButtonVariant.secondary:
        return theme.colorScheme.secondary; // Purple border
      case ButtonVariant.disabled:
        return theme.disabledColor; // Light gray border
      default:
        return null;
    }
  }

  bool get isEnabled {
    return this != ButtonVariant.disabled;
  }
}

/// Base custom button widget with configurable size, variant, and callback
class CustomButton extends StatelessWidget {
  /// The text to display on the button
  final String text;

  /// The size of the button
  final ButtonSize size;

  /// The variant/style of the button
  final ButtonVariant variant;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Optional icon to display before the text
  final IconData? icon;

  /// Whether the button should take full width
  final bool fullWidth;

  /// Optional custom text color (overrides variant default)
  final Color? customTextColor;

  /// Optional custom icon color (overrides variant default)
  final Color? customIconColor;

  /// Whether button should be filled (true) or bordered (false)
  /// Default is true (filled)
  final bool isFilled;

  const CustomButton({
    Key? key,
    required this.text,
    this.size = ButtonSize.medium,
    this.variant = ButtonVariant.primary,
    this.onPressed,
    this.icon,
    this.fullWidth = true,
    this.customTextColor,
    this.customIconColor,
    this.isFilled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = variant.isEnabled && onPressed != null;

    // Get colors from theme via variant extension
    final variantBackgroundColor = variant.getBackgroundColor(context);
    final variantTextColor = variant.getTextColor(context);
    final variantBorderColor = variant.getBorderColor(context);

    // Determine final colors
    final finalTextColor = customTextColor ?? variantTextColor;
    final finalIconColor = customIconColor ?? finalTextColor;

    // Determine background and border based on isFilled
    final finalBackgroundColor =
        isFilled ? variantBackgroundColor : Colors.transparent;

    final finalBorderColor = !isFilled
        ? (variantBorderColor ?? variantBackgroundColor)
        : (variantBorderColor ?? Colors.transparent);

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: size.height,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: finalBackgroundColor,
          foregroundColor: finalTextColor,
          disabledBackgroundColor: finalBackgroundColor,
          disabledForegroundColor: finalTextColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(size.height / 2),
            side: BorderSide(
              color: finalBorderColor,
              width: !isFilled ? 1.0 : 0,
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: size.height * 0.5,
            vertical: 0,
          ),
          textStyle: theme.textTheme.labelLarge?.copyWith(
            fontSize: size.fontSize,
            fontWeight: size.fontWeight,
            color: finalTextColor,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: size.fontSize + 2,
                color: finalIconColor,
              ),
              SizedBox(width: size.fontSize * 0.5),
            ],
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: size.fontSize,
                  fontWeight: size.fontWeight,
                  color: finalTextColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Convenience constructors for common button types
class PrimaryButton extends CustomButton {
  const PrimaryButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.primary,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class SecondaryButton extends CustomButton {
  const SecondaryButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.secondary,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class WarningButton extends CustomButton {
  const WarningButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.warning,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class DestructiveButton extends CustomButton {
  const DestructiveButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.destructive,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class PositiveButton extends CustomButton {
  const PositiveButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.positive,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class ActiveButton extends CustomButton {
  const ActiveButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    VoidCallback? onPressed,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.active,
          onPressed: onPressed,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}

class DisabledButton extends CustomButton {
  const DisabledButton({
    Key? key,
    required String text,
    ButtonSize size = ButtonSize.medium,
    IconData? icon,
    bool fullWidth = true,
    Color? customTextColor,
    Color? customIconColor,
    bool isFilled = true,
  }) : super(
          key: key,
          text: text,
          size: size,
          variant: ButtonVariant.disabled,
          onPressed: null,
          icon: icon,
          fullWidth: fullWidth,
          customTextColor: customTextColor,
          customIconColor: customIconColor,
          isFilled: isFilled,
        );
}
