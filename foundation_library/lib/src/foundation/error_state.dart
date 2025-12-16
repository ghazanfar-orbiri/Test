import 'package:foundation_library/foundation_library.dart';

class ErrorStateWidget extends StatelessWidget {
  final String? imagePath;
  final IconData? icon;
  final String? title;
  final String? message;
  final Color? iconColor;
  final double? iconSize;
  final VoidCallback? onRetry;
  final String? retryButtonText;
  final String? waitingText;

  const ErrorStateWidget({
    super.key,
    this.imagePath,
    this.icon,
    this.title,
    this.message,
    this.iconColor,
    this.iconSize = 150,
    this.onRetry,
    this.retryButtonText,
    this.waitingText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final actualTitle = title ?? 'error_no_internet'.tr;
    final actualMessage = message ?? 'error_no_internet_message'.tr;
    final actualWaitingText = waitingText ?? 'error_waiting_connection'.tr;

    return Scaffold(
      appBar: CommonAppBar(
        title: actualTitle,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Display image or icon
          if (imagePath != null)
            Image.asset(
              imagePath!,
              height: 150,
              width: 150,
            )
          else
            Icon(
              icon ?? Icons.wifi_off_rounded,
              size: iconSize,
              color: iconColor ?? Colors.grey[400],
            ),

          // Message
          Text(
            actualMessage,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ).marginSymmetric(vertical: 16),

          // Loading indicator

          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.primaryColor,
            ),
          ),
          Text(actualWaitingText, style: theme.textTheme.bodySmall)
              .marginSymmetric(vertical: 16),
        ],
      ),
    );
  }
}
