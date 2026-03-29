import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

class DisplayScale {
  final double x;
  final double y;
  final int fractionDigits;

  DisplayScale({
    required this.x,
    required this.y,
    required this.fractionDigits,
  });
}

class DrawContext {
  final Canvas canvas;
  final Constraints cons;
  final TextPainter textPainter;
  final Offset Function(Constraints cons, Offset p) mapToScreen;
  final DisplayScale displayScale;

  DrawContext({
    required this.mapToScreen,
    required this.canvas,
    required this.cons,
    required this.textPainter,
    required this.displayScale,
  });
}
