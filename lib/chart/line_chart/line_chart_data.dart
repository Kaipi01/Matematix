import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

class LineChartData {
  final CustomFunctionChart functionChart;
  bool isCurved;
  bool show;
  double curveSmoothness;
  Color? belowBarColor;
  Color? aboveBarColor;

  LineChartData({
    required this.functionChart,
    this.isCurved = true,
    this.belowBarColor,
    this.show = true,
    this.curveSmoothness = 0.35,
  });
}
