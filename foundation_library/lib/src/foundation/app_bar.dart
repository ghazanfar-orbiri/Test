/// Orbiri Common AppBar widget
import 'package:foundation_library/foundation_library.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  // Leading parameters
  final bool showBack;
  final VoidCallback? onBackPressed;
  final String? backText;

  // Center parameters
  final String? title;
  final String? logoAssetPath;
  final double? logoHeight;
  final double? logoWidth;

  // Trailing parameters
  final bool showLogout;
  final VoidCallback? onLogoutPressed;
  final String? logoutText;

  // Customization parameters
  final Color? backgroundColor;
  final double? elevation;
  final List<Widget>? customActions;

  const CommonAppBar({
    super.key,
    // Leading
    this.showBack = false,
    this.onBackPressed,
    this.backText,
    // Center
    this.title,
    this.logoAssetPath,
    this.logoHeight = 40,
    this.logoWidth = 40,
    // Trailing
    this.showLogout = false,
    this.onLogoutPressed,
    this.logoutText,
    // Customization
    this.backgroundColor,
    this.elevation = 0,
    this.customActions,
  }) : assert(
          title != null || logoAssetPath != null,
          'Either title or logoAssetPath must be provided',
        );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      leadingWidth: 100,
      backgroundColor: backgroundColor ?? theme.primaryColor,
      elevation: elevation,
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading: showBack ? _buildLeading(context, theme) : null,
      title: _buildTitle(theme),
      actions: _buildActions(context, theme),
    );
  }

  Widget? _buildLeading(BuildContext context, ThemeData theme) {
    final actualBackText = backText ?? 'general_back'.tr;

    return InkWell(
      onTap: onBackPressed ?? () => Navigator.of(context).pop(),
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.chevron_left,
            color: theme.colorScheme.onPrimary,
            size: 35,
          ),
          if (actualBackText.isNotEmpty)
            Text(
              actualBackText,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onPrimary,fontWeight: FontWeight.w400),
            ),
        ],
      ),
    );
  }

  Widget _buildTitle(ThemeData theme) {
    if (logoAssetPath != null) {
      return Image.asset(
        logoAssetPath!,
        height: logoHeight,
        width: logoWidth,
        fit: BoxFit.contain,
      );
    }

    return Text(
      title!,
      style: theme.textTheme.bodyLarge
          ?.copyWith(color: theme.colorScheme.onPrimary,fontWeight: FontWeight.w600),
    );
  }

  List<Widget>? _buildActions(BuildContext context, ThemeData theme) {
    final actions = <Widget>[];

    if (showLogout) {
      final actualLogoutText = logoutText ?? 'general_logout'.tr;

      actions.add(
        InkWell(
          onTap: onLogoutPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                actualLogoutText,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onPrimary,fontWeight: FontWeight.w400),
              ),
            ),
          ),
        ),
      );
    }

    if (customActions != null && customActions!.isNotEmpty) {
      actions.addAll(customActions!);
    }

    return actions.isEmpty ? null : actions;
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
