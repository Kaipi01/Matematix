import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_painter.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

class CustomCartesianCoordinateAxisPainter extends CustomChartPainter {
  CustomCartesianCoordinateAxisPainter(super.chart);

  @override
  Offset mapToScreen(Constraints cons, Offset p) {
    final double wHalf = (cons.width / 2.0) + cons.startPoint.dx;
    final double hHalf = (cons.height / 2.0) + cons.startPoint.dy;
    final double sx = p.dx * (cons.width / cons.scale);
    final double sy = p.dy * (cons.height / cons.scale);
    return Offset(wHalf + sx, hHalf - sy);
  }

  @override
  void drawBackgroundChart(DrawContext ctx) {
    drawCartesianCoordinateAxisChart(ctx, Colors.white, Colors.grey[800]!);
  }
}
