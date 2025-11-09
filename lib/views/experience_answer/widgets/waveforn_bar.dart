import 'dart:math' as math;
import 'package:flutter/material.dart';

class WaveformBars extends StatelessWidget {
  final List<double> samples;
  final Color barColor;
  const WaveformBars({
    Key? key,
    required this.samples,
    this.barColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final s = samples.isEmpty ? List<double>.filled(36, 0.05) : samples;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final barCount = s.length;
        final spacing = math.max(1.0, (w / barCount) * 0.12);
        final barWidth = (w - (spacing * (barCount - 1))) / barCount;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(barCount, (i) {
            final v = s[i].clamp(0.01, 1.0);
            final barHeight = v * h;
            return Padding(
              padding: EdgeInsets.only(right: i == barCount - 1 ? 0 : spacing),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: barWidth,
                  height: barHeight,
                  decoration: BoxDecoration(
                    color: barColor.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
