import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:matematix/math/functions.dart';

double calcDistanceOfTwoPoints(Offset a, Offset b) {
  return math.sqrt(math.pow(b.dx - a.dx, 2) + math.pow(b.dy - a.dy, 2));
}

Offset calcMidpoint(Offset a, Offset b) {
  return Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
}

SlopeEquationValues calcLineEquation(Offset a, Offset b) {
  final double slope = (b.dy - a.dy) / (b.dx - a.dx);
  final double intercept = a.dy - slope * a.dx;
  return SlopeEquationValues(slope, intercept);
}

Offset calcRightTriangleCPoint(Offset a, Offset b) {
  if ((b.dx - a.dx).abs() < 0.0001) return Offset(double.nan, double.nan);
  return Offset(a.dx, b.dy);
}

SlopeEquationValues calcPerpendicularBisector(Offset a, Offset b) {
  final Offset s = calcMidpoint(a, b);
  final SlopeEquationValues line = calcLineEquation(a, b);
  final double aPerp = -1.0 / line.a;
  final double bPerp = s.dy - aPerp * s.dx;
  return SlopeEquationValues(aPerp, bPerp);
}
