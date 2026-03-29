import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_painter.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

class CustomBoxChartPainter extends CustomChartPainter {
  CustomBoxChartPainter(super.chart);

  @override
  Offset mapToScreen(Constraints cons, Offset p) {
    final double width = cons.startPoint.dx;
    final double height = (cons.height) + cons.startPoint.dy;
    final double sx = p.dx * (cons.width / cons.scale);
    final double sy = p.dy * (cons.height / cons.scale);
    return Offset(width + sx, height - sy);
  }

  @override
  void drawBackgroundChart(DrawContext ctx) {
    final v = ChartDrawValues.fromConstraints(cons!);

    drawChartGrid(ctx, v, Colors.grey[800]!);
  }
}
