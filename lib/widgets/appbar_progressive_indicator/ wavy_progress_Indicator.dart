import 'package:flutter/material.dart';
import 'package:hotspot_hosts/widgets/appbar_progressive_indicator/progressive_clipper.dart';
import 'package:hotspot_hosts/widgets/appbar_progressive_indicator/wavy_painter.dart';

class WavyProgressIndicator extends StatefulWidget {
  final double progress;
  final double height;
  final Color filledColor;
  final Color baseColor;

  const WavyProgressIndicator({
    Key? key,
    required this.progress,
    this.height = 18.0,
    this.filledColor = const Color(0xFF7C66FF),
    this.baseColor = const Color(0xFF3A3A3A),
  }) : super(key: key);

  @override
  State<WavyProgressIndicator> createState() => _WavyProgressIndicatorState();
}

class _WavyProgressIndicatorState extends State<WavyProgressIndicator> {
  @override
  Widget build(BuildContext context) {
    const double phase = 0.0;
    return SizedBox(
      height: widget.height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fullWidth = constraints.maxWidth;
          return ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              color: Colors.black.withOpacity(0.10),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(
                    size: Size(fullWidth, widget.height),
                    painter: WavyPainter(
                      phase: phase,
                      color: widget.baseColor.withOpacity(0.7),
                      strokeWidth: 1.9,
                      amplitude: 2.2,
                      wavelength: 28.0,
                      samplesPerWave: 6,
                    ),
                  ),
                  CustomPaint(
                    size: Size(fullWidth, widget.height),
                    painter: WavyPainter(
                      phase: phase + 1.2,
                      color: widget.baseColor.withOpacity(0.45),
                      strokeWidth: 1.3,
                      amplitude: 1.6,
                      wavelength: 28.0,
                      samplesPerWave: 6,
                    ),
                  ),
                  ClipRect(
                    clipper: ProgressClipper(widget.progress * fullWidth),
                    child: CustomPaint(
                      size: Size(fullWidth, widget.height),
                      painter: WavyPainter(
                        phase: phase + 0.4,
                        color: widget.filledColor,
                        strokeWidth: 2.0,
                        amplitude: 2.2,
                        wavelength: 28.0,
                        samplesPerWave: 6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
