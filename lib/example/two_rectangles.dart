import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_draw.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';
import 'package:matematix/math/functions.dart';
import 'package:matematix/math/geometry.dart';

class ProgramEntryData {
  Offset a1;
  Offset a2;
  Offset b1;
  Offset b2;

  ProgramEntryData({
    required this.a1,
    required this.a2,
    required this.b1,
    required this.b2,
  });
}

class TwoRectanglesExample implements CustomChartDraw {
  @override
  void draw(DrawContext ctx) {
    final data = ProgramEntryData(
      a1: const Offset(-3, 0),
      a2: const Offset(3, 4),
      b1: const Offset(0, -1),
      b2: const Offset(9, 2),
    );

    // Obliczenia geometryczne
    final Offset a3 = calcRightTriangleCPoint(data.a1, data.a2);
    final Offset a4 = Offset(data.a2.dx, data.a1.dy);
    final Offset b3 = calcRightTriangleCPoint(data.b1, data.b2);
    final Offset b4 = Offset(data.b2.dx, data.b1.dy);

    final rectAColor = Color.fromRGBO(0, 255, 0, 0.15);
    final rectBColor = Color.fromRGBO(0, 0, 255, 0.15);

    // Punkty A
    drawLabeledPoint(ctx, data.a1, 'A1', Colors.red);
    drawLabeledPoint(ctx, data.a2, 'A2', Colors.blue);
    drawLabeledPoint(ctx, a3, 'A3', Colors.white);
    drawLabeledPoint(ctx, a4, 'A4', Colors.orange);

    // Punkty B
    drawLabeledPoint(ctx, data.b1, 'B1', Colors.green);
    drawLabeledPoint(ctx, data.b2, 'B2', Colors.yellow);
    drawLabeledPoint(ctx, b3, 'B3', Colors.cyan);
    drawLabeledPoint(ctx, b4, 'B4', Colors.deepPurple);

    // Prostokąty
    final RectangleVertices rectA = RectangleVertices(
      a: a3,
      b: data.a1,
      c: a4,
      d: data.a2,
    );
    final RectangleVertices rectB = RectangleVertices(
      a: b3,
      b: data.b1,
      c: b4,
      d: data.b2,
    );
    drawCustomRectangleLines(ctx, rectA, rectAColor);
    drawCustomRectangleLines(ctx, rectB, rectBColor);

    // Rozmiary prostokątów
    final Offset aRecSize = Offset(
      calcDistanceOfTwoPoints(a3, data.a2),
      calcDistanceOfTwoPoints(a3, data.a1),
    );
    final Offset bRecSize = Offset(
      calcDistanceOfTwoPoints(b3, data.b2),
      calcDistanceOfTwoPoints(b3, data.b1),
    );

    drawCustomTriangleLines(ctx, data.a1, a3, data.a2, Colors.orange);
    drawCustomRectangle(ctx, a3, aRecSize, rectAColor);
    drawCustomRectangle(ctx, b3, bRecSize, rectBColor);

    // Środek S i okrąg
    final Offset s = calcMidpoint(data.a1, data.a2);
    final Offset sScreen = ctx.mapToScreen(ctx.cons, s);
    drawLabeledPoint(ctx, s, 'S', Colors.deepPurple);

    final double r = valToScreenX(
      ctx.cons,
      calcDistanceOfTwoPoints(data.a1, s),
    );
    final paint = Paint()..color = Colors.deepPurple.withValues(alpha: 0.15);
    ctx.canvas.drawCircle(sScreen, r, paint);

    // Prosta prostopadła
    final SlopeEquationValues eq = calcPerpendicularBisector(data.a1, data.a2);
    final LinearFunctionChart line = LinearFunctionChart(
      function: linearFunction,
      a: eq.a,
      b: eq.b,
      color: Colors.orange,
    );
    drawLinearFunctionChart(ctx, line);
  }

  @override
  DisplayScale? getDisplayScale() {
    return null;
  }
}
