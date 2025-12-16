import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Two fixed sizes per spec.
enum SafetyScoreSize { small, medium }

/// Reusable circular safety score indicator.
/// - value: 1..10 (asserted)
/// - size: small (48x48) or medium (64x64)
class SafetyScore extends StatelessWidget {
  const SafetyScore({
    Key? key,
    required this.value,
    this.size = SafetyScoreSize.medium,
  })  : assert(value >= 1 && value <= 10,
            'SafetyScore.value must be between 1 and 10'),
        super(key: key);

  /// Small convenience constructor.
  const SafetyScore.small({
    Key? key,
    required int value,
  }) : this(key: key, value: value, size: SafetyScoreSize.small);

  /// Medium convenience constructor.
  const SafetyScore.medium({
    Key? key,
    required int value,
  }) : this(key: key, value: value, size: SafetyScoreSize.medium);

  final int value;
  final SafetyScoreSize size;

  double get _dimension => switch (size) {
        SafetyScoreSize.small => 48,
        SafetyScoreSize.medium => 64,
      };

  double get _strokeWidth => switch (size) {
        SafetyScoreSize.small => 6,
        SafetyScoreSize.medium => 8,
      };

  double get _fontSize => switch (size) {
        SafetyScoreSize.small => 18,
        SafetyScoreSize.medium => 24,
      };

  // Built-in color logic
  Color get _ringColor {
    if (value <= 3) return const Color(0xFFE91E63); // pink
    if (value <= 6) return const Color(0xFFF97316); // orange
    return const Color(0xFF10B981); // green
  }

  // Neutral track color (looks good on light/dark backgrounds)
  static const Color _trackColor = Color(0xFFE8EDF3);

  @override
  Widget build(BuildContext context) {
    final dimension = _dimension;
    final ringColor = _ringColor;

    return SizedBox(
      width: dimension,
      height: dimension,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The ring
          CustomPaint(
            size: Size.square(dimension),
            painter: _SafetyRingPainter(
              progress: value / 10.0,
              trackColor: _trackColor.withOpacity(
                  Theme.of(context).brightness == Brightness.dark ? 0.25 : 1.0),
              progressColor: ringColor,
              strokeWidth: _strokeWidth,
            ),
          ),
          // The number in the middle
          Text(
            '$value',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: _fontSize,
              fontWeight: FontWeight.w700,
              color: ringColor,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyRingPainter extends CustomPainter {
  _SafetyRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  }) : assert(progress >= 0 && progress <= 1);

  final double progress; // 0..1
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final startAngle = -math.pi / 2; // start at top
    final sweep = progress * 2 * math.pi;

    final paintBase = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Track (full circle)
    canvas.drawArc(
      rect.deflate(strokeWidth / 2),
      0,
      2 * math.pi,
      false,
      paintBase..color = trackColor,
    );

    // Progress arc
    if (progress > 0) {
      canvas.drawArc(
        rect.deflate(strokeWidth / 2),
        startAngle,
        sweep,
        false,
        paintBase..color = progressColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SafetyRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
