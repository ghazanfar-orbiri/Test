import 'package:flutter/material.dart';

/// Represents a time slot within a day, inclusive of [start] and exclusive of [end].
/// Times are expressed in minutes since 00:00 (0..1440).
class DayTimeSlot {
  final int startMinutes; // 0..1439
  final int endMinutes; // 1..1440
  const DayTimeSlot({required this.startMinutes, required this.endMinutes})
      : assert(0 <= startMinutes && startMinutes < 1440),
        assert(0 < endMinutes && endMinutes <= 1440),
        assert(startMinutes < endMinutes);

  /// Convenience: from "HH:mm" strings
  factory DayTimeSlot.hhmm(String start, String end) {
    int toMin(String s) {
      final parts = s.split(':').map(int.parse).toList();
      return parts[0] * 60 + parts[1];
    }

    return DayTimeSlot(startMinutes: toMin(start), endMinutes: toMin(end));
  }

  String get label => '${_fmt(startMinutes)}–${_fmt(endMinutes)}';

  static String _fmt(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(h)}:${two(m)}';
  }
}

/// A single horizontal 24h bar with one or more opening slots.
class OpeningHoursBar extends StatelessWidget {
  final List<DayTimeSlot> slots;

  // Visual tuning
  final double height;
  final double radius;
  final bool showHourTicks;
  final EdgeInsets padding;
  final Color trackColor;
  final Color slotColor;
  final Color tickColor;
  final Color labelColor;

  const OpeningHoursBar({
    Key? key,
    required this.slots,
    this.height = 10,
    this.radius = 12,
    this.showHourTicks = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    this.trackColor = const Color(0xFFE9EDF2),
    this.slotColor = const Color(0xFF01C38D),
    this.tickColor = const Color(0xFFBFC6CE),
    this.labelColor = const Color(0xFF6D7681),
  }) : super(key: key);

  static const _minutesInDay = 24 * 60;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      fontSize: 14,
      color: labelColor,
      fontWeight: FontWeight.w600,
    );

    // extra vertical room for ticks + chevron + label text
    final ticksSpace = showHourTicks ? 16.0 : 0.0;
    const gapToLabels = 8.0;
    final estimatedLabelHeight =
        _measureText('00:00–00:00', labelStyle).height; // safe max
    final stackHeight =
        height + ticksSpace + gapToLabels + estimatedLabelHeight;

    return LayoutBuilder(
      builder: (context, c) {
        final trackWidth = c.maxWidth - padding.horizontal;
        double toPx(int minutes) => (minutes / _minutesInDay) * trackWidth;

        return Padding(
          padding: padding,
          child: SizedBox(
            height: stackHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Track
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: height,
                    decoration: BoxDecoration(
                      color: trackColor,
                      borderRadius: BorderRadius.circular(radius),
                    ),
                  ),
                ),

                // Hour ticks
                if (showHourTicks) ..._buildTicks(trackWidth),

                // Slots + chevrons + labels
                ...slots.expand((s) {
                  final left = toPx(s.startMinutes);
                  final width = toPx(s.endMinutes) - left;
                  final center = left + width / 2;

                  // label measurement for perfect centering
                  final tp = _measureText(s.label, labelStyle);
                  final labelWidth = tp.width;
                  final labelTop = height + ticksSpace + gapToLabels;

                  return [
                    // Green segment
                    Positioned(
                      top: 0,
                      left: left,
                      width: width,
                      height: height,
                      child: Container(
                        decoration: BoxDecoration(
                          color: slotColor,
                          borderRadius: BorderRadius.circular(radius),
                        ),
                      ),
                    ),
                    // Chevron (down triangle)
                    Positioned(
                      top: height - 1,
                      left: center - 6,
                      child: _DownTriangle(color: slotColor, size: 12),
                    ),
                    // Label centered under the chevron
                    Positioned(
                      top: labelTop,
                      left: (center - labelWidth / 2)
                          .clamp(0.0, trackWidth - labelWidth),
                      // Ensure label stays within the track bounds
                      width: labelWidth,
                      child: IgnorePointer(
                        child: Text(s.label,
                            style: labelStyle, textAlign: TextAlign.center),
                      ),
                    ),
                  ];
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildTicks(double trackWidth) {
    const everyHours = 2;
    final tickCount = (24 / everyHours).round() + 1;
    return List.generate(tickCount, (i) {
      final minutes = i * everyHours * 60;
      final x = (minutes / _minutesInDay) * trackWidth;
      final isMajor = i % 3 == 0; // every 6h taller
      return Positioned(
        top: (height / 2) - (isMajor ? 10 : 7),
        left: x - 0.5,
        child: Container(width: 1, height: isMajor ? 20 : 14, color: tickColor),
      );
    });
  }

  // Measures text so we can center labels exactly under their chevrons.
  static TextPainter _measureText(String text, TextStyle style) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    return tp;
  }
}

/// Small downward triangle used as segment marker.
class _DownTriangle extends StatelessWidget {
  final Color color;
  final double size;
  const _DownTriangle({required this.color, this.size = 10, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.6),
      painter: _DownTrianglePainter(color),
    );
  }
}

class _DownTrianglePainter extends CustomPainter {
  final Color color;
  _DownTrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
