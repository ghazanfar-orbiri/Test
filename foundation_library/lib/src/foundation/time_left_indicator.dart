import 'package:flutter/material.dart';

/// TimeLeftIndicator — drop-in replacement for LinearProgressIndicator
/// - Auto colors by value:
///   * >= 0.66  -> green
///   * 0.33–0.66 -> orange
///   * < 0.33   -> pink/magenta
/// - Nice rounded track + subtle border that tints with the bar color
/// - Animates smoothly when the value changes
class TimeLeftIndicator extends StatelessWidget {
  const TimeLeftIndicator({
    Key? key,
    required this.value,
    this.minHeight = 10,
    this.semanticsLabel,
    this.animationDuration = const Duration(milliseconds: 400),
    this.curve = Curves.easeOutCubic,
    this.backgroundColor, // defaults to themed surface/white with slight opacity
    this.trackBorder = true,
    this.radius,
  }) : super(key: key);

  /// 0.0 to 1.0
  final double value;

  /// Height of the bar (similar to LinearProgressIndicator.minHeight in Material 3)
  final double minHeight;

  /// Optional accessibility label
  final String? semanticsLabel;

  /// Animate value changes
  final Duration animationDuration;
  final Curve curve;

  /// Override the track color (the “empty” part). Defaults chosen from theme.
  final Color? backgroundColor;

  /// Draw a subtle border around the track, tinted by the active color.
  final bool trackBorder;

  /// Corner radius override; defaults to fully rounded (minHeight/2).
  final BorderRadius? radius;

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    final scheme = Theme.of(context).colorScheme;

    // Auto color palette (tuned for both light and dark themes)
    Color active = _colorFor(v, scheme);
    final track = backgroundColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? Colors.white.withOpacity(0.10)
            : Colors.white);

    final r = radius ?? BorderRadius.circular(minHeight / 2);
    final borderColor =
        active.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.35 : 0.25);

    return Semantics(
      label: semanticsLabel,
      value: '${(v * 100).round()}%',
      child: ClipRRect(
        borderRadius: r,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: track,
            borderRadius: r,
            border: trackBorder ? Border.all(color: borderColor, width: 1) : null,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth * v;
              return Stack(
                children: [
                  // Filled part
                  AnimatedContainer(
                    duration: animationDuration,
                    curve: curve,
                    width: width,
                    height: minHeight,
                    decoration: BoxDecoration(
                      color: active,
                      borderRadius: r,
                      boxShadow: [
                        // subtle glow to give depth on dark backgrounds
                        BoxShadow(
                          color: active.withOpacity(0.25),
                          blurRadius: 6,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                  ),
                  // Keep a consistent height
                  SizedBox(height: minHeight),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // Value → color mapping (tweak thresholds/palette to taste)
  static Color _colorFor(double v, ColorScheme scheme) {
    // Green (healthy), Orange (warning), Pink/Magenta (critical)
    final green = const Color(0xFF06A36E); // teal-500 vibe
    final orange = const Color(0xFFF45809); // orange-600
    final red = const Color(0xFFF40967); // vivid pink

    if (v >= 0.50) return green; // 50%+
    if (v >= 0.25) return orange; // 25%+
    return red; // < 25%
  }
}
