/// Common card with optional footer
import 'package:flutter/material.dart';

class CommonAppCard extends StatelessWidget {
  final Widget body;
  final Color? bgColor;
  final double radius;
  final bool showFooter;
  final Color? footerColor;
  final List<Widget>? footerChildren;
  final EdgeInsets? footerPadding;
  final MainAxisAlignment? footerMainAxisAlignment;

  const CommonAppCard({
    super.key,
    required this.body,
    this.bgColor,
    this.radius = 8.0,
    this.showFooter = false,
    this.footerColor,
    this.footerChildren,
    this.footerPadding,
    this.footerMainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: bgColor ?? theme.cardTheme.color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          body,
          if (showFooter && footerChildren != null)
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: footerColor ?? theme.colorScheme.onTertiary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(radius),
                  bottomRight: Radius.circular(radius),
                ),
              ),
              padding: footerPadding ?? const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment:
                    footerMainAxisAlignment ?? MainAxisAlignment.spaceBetween,
                children: footerChildren!,
              ),
            ),
        ],
      ),
    );
  }
}