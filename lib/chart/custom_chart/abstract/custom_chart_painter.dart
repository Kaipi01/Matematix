import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_draw.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

abstract class CustomChartPainter extends CustomPainter {
  Constraints? cons;
  final CustomChartDraw chart;

  CustomChartPainter(this.chart);

  Offset mapToScreen(Constraints cons, Offset p);
  void drawBackgroundChart(DrawContext ctx);

  void setConstraints(Constraints cons) {
    this.cons = cons;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (cons == null) {
      throw Exception("Constraints not set !");
    }

    final Rect clipRect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.clipRect(clipRect);

    final ctx = DrawContext(
      mapToScreen: mapToScreen,
      canvas: canvas,
      cons: cons!,
      textPainter: TextPainter(textDirection: TextDirection.ltr),
      displayScale:
          chart.getDisplayScale() ??
          DisplayScale(x: 1, y: 1, fractionDigits: 0),
    );
    // draw background
    drawBackgroundChart(ctx);

    // draw border
    final Paint borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Rect borderRect = Rect.fromLTWH(
      1,
      1,
      size.width - 2,
      size.height - 2,
    );
    canvas.drawRect(borderRect, borderPaint);

    // draw content
    chart.draw(ctx);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
