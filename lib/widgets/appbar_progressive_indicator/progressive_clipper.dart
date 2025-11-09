import 'dart:ui';
import 'package:flutter/material.dart';

class ProgressClipper extends CustomClipper<Rect> {
  final double revealWidth;
  ProgressClipper(this.revealWidth);
  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, revealWidth.clamp(0.0, size.width), size.height);
  @override
  bool shouldReclip(covariant ProgressClipper oldClipper) =>
      oldClipper.revealWidth != revealWidth;
}
