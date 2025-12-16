import 'dart:async';
import 'package:flutter/material.dart';
import 'package:foundation_library/foundation_library.dart';

/// Rebuilds once per second while `running` and `left > 0`.
class Countdown extends StatefulWidget {
  final Duration total;
  final Duration Function() remainingProvider; 
  final String Function(Duration) format;
  final VoidCallback? onTick;
  final bool showTotal; 
  final bool fullWidthIndicator; 

  const Countdown({
    super.key,
    required this.total,
    required this.remainingProvider,
    required this.format,
    this.onTick,
    this.showTotal = true, // default true to not break existing code
    this.fullWidthIndicator = false, // default false to not break existing code
  });

  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  Timer? _ticker;
  late Duration _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = widget.remainingProvider();

    // Align to wall clock seconds
    final ms = 1000 - DateTime.now().millisecond;
    _ticker = Timer(Duration(milliseconds: ms), () {
      if (!mounted) return;
      _tick();
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    });
  }

  void _tick() {
    setState(() {
      _remaining = widget.remainingProvider();
    });
    widget.onTick?.call();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clampedMs =
        _remaining.inMilliseconds.clamp(0, widget.total.inMilliseconds);
    final pct = widget.total.inMilliseconds == 0
        ? 0.0
        : clampedMs / widget.total.inMilliseconds;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              widget.format(Duration(milliseconds: clampedMs)),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(width: 4),
            if (widget.showTotal) ...[
              const Text(
                'time left',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
              ),
            ]
          ],
        ),
        if (widget.showTotal) ...[
          const SizedBox(height: 2),
          Text(
            '${widget.format(widget.total)} total',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
        const SizedBox(height: 4),
        SizedBox(
          width: widget.fullWidthIndicator ? double.infinity : 140,
          child: TimeLeftIndicator(
            value: pct.clamp(0.0, 1.0),
            minHeight: 6,
            backgroundColor: Colors.grey.shade200,
          ),
        ),
      ],
    );
  }
}