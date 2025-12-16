
/// PIN/OTP input composed field
import 'package:foundation_library/foundation_library.dart';
import 'package:pinput/pinput.dart';

class CommonPinInput extends StatelessWidget {
  final int length;
  final TextEditingController? controller;
  final Function(String)? onCompleted;
  final Function(String)? onChanged;
  final bool hasError;
  final bool enabled;
  final FocusNode? focusNode;

  const CommonPinInput({
    super.key,
    this.length = 6,
    this.controller,
    this.onCompleted,
    this.onChanged,
    this.hasError = false,
    this.enabled = true,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final defaultPinTheme = PinTheme(
      width: 48,
      height: 56,
      textStyle: theme.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: colorScheme.primary,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: colorScheme.outline,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: colorScheme.primary,
        width: 2,
      ),
      borderRadius: BorderRadius.circular(4),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(
          color: colorScheme.onSurface,
          width: 2,
        ),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      textStyle: theme.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: colorScheme.error,
      ),
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(
          color: colorScheme.error,
          width: 2,
        ),
      ),
    );

    return Pinput(
      length: length,
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      defaultPinTheme: hasError ? errorPinTheme : defaultPinTheme,
      focusedPinTheme: hasError ? errorPinTheme : focusedPinTheme,
      submittedPinTheme: hasError ? errorPinTheme : submittedPinTheme,
      errorPinTheme: errorPinTheme,
      onCompleted: onCompleted,
      onChanged: onChanged,
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
      cursor: Container(
        width: 2,
        height: 24,
        decoration: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(1),
        ),
      ),
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.characters,
    );
  }
}
