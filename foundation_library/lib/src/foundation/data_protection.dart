/// Inline policy text with link to data protection policy
import 'package:foundation_library/foundation_library.dart';

class CommonPolicyText extends StatelessWidget {
  final String? leadingText;
  final String? linkText;
  final String url;
  final double fontSize;
  final Color? leadingColor;
  final Color? linkColor;
  final FontWeight linkFontWeight;
  final EdgeInsets margin;

  const CommonPolicyText({
    super.key,
    this.leadingText,
    this.linkText,
    this.url = 'https://www.orbiri.com/privacy-policy',
    this.fontSize = 12,
    this.leadingColor,
    this.linkColor,
    this.linkFontWeight = FontWeight.bold,
    this.margin = const EdgeInsets.symmetric(vertical: 20),
  });

  void _handleLinkTap() async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.inAppWebView,
        );
      } else {
        throw 'Could not launch $url';
      }
    } catch (e) {
      print('Error opening URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final actualLeadingText = leadingText ??
        "screen_setup_complete_screen_setup_complete_by_continuing".tr;
    final actualLinkText = linkText ??
        "screen_setup_complete_screen_setup_complete_data_protection_policy".tr;

    return Container(
      margin: margin,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            actualLeadingText,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w400, fontSize: 11),
          ),
          GestureDetector(
            onTap: _handleLinkTap,
            child: Text(
              actualLinkText,
              style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 12,
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
