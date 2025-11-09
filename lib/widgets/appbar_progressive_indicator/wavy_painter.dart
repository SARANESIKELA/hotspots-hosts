import 'dart:math' as math;

import 'package:flutter/material.dart';

class WavyPainter extends CustomPainter {
  final double phase;
  final Color color;
  final double strokeWidth;
  final double amplitude;
  final double wavelength; // pixels per wave cycle (higher = longer waves)
  final int samplesPerWave; // controls sampling density (higher = smoother)

  WavyPainter({
    required this.phase,
    required this.color,
    required this.strokeWidth,
    required this.amplitude,
    required this.wavelength,
    this.samplesPerWave = 6,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true
      ..color = color;

    final path = Path();
    final centerY = size.height / 2;
    final width = size.width;

    // compute frequency from wavelength so we get many small scallops
    final freq = (2 * math.pi) / wavelength;
    final waveCountApprox = (width / wavelength).clamp(6.0, 200.0);

    // total samples: waves * samplesPerWave
    final int samples = (waveCountApprox * samplesPerWave).toInt().clamp(
      80,
      2000,
    );

    for (int i = 0; i <= samples; i++) {
      final x = (i / samples) * width;
      final y = centerY + amplitude * math.sin(freq * x + phase);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant WavyPainter old) =>
      old.phase != phase ||
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.amplitude != amplitude ||
      old.wavelength != wavelength ||
      old.samplesPerWave != samplesPerWave;
}
