import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_draw.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';
import 'package:matematix/math/geometry.dart';

class Matura2026Zadanie24 implements CustomChartDraw {
  @override
  void draw(DrawContext ctx) {
    final Offset A = Offset(-3, 0);
    final Offset A_prime = Offset(3, 0);
    final Offset C = Offset(5, 6);
    final Offset C_prime = Offset(-5, 6);

    final Offset S = calcMidpoint(A, C);
    final Offset S_prime = calcMidpoint(A_prime, C_prime);
    final double r = calcDistanceOfTwoPoints(S_prime, A_prime);

    drawLabeledPoint(ctx, A, "A", Colors.orange);
    drawLabeledPoint(ctx, C, "C", Colors.orange);
    drawLabeledPoint(ctx, S, "S", Colors.orange);
    drawLine(ctx, A, C, Colors.orange);

    drawLabeledPoint(ctx, A_prime, "A'", Colors.lightBlue);
    drawLabeledPoint(ctx, C_prime, "C'", Colors.lightBlue);
    drawLabeledPoint(ctx, S_prime, "S'", Colors.lightBlue);
    drawLine(ctx, A_prime, C_prime, Colors.lightBlue);

    drawText(ctx, Offset(1, 9), "(x-a)^2 + (y-b)^2 = r", 16, Colors.white);
    drawText(ctx, Offset(1, 8), "r = $r", 16, Colors.white);
    drawCustomCircleBorder(
      ctx,
      S_prime,
      r,
      const Color.fromARGB(75, 3, 168, 244),
    );
  }

  @override
  DisplayScale? getDisplayScale() {
    return null;
  }
}
