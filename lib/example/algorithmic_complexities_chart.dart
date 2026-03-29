import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';
import 'package:matematix/chart/line_chart/abstract/line_chart_draw.dart';
import 'package:matematix/chart/line_chart/line_chart_data.dart';
import 'package:matematix/chart/line_chart/line_chart_properties.dart';
import 'dart:math' as math;

class AlgorithmicComplexitiesChart implements LineChartDraw {
  // List<FlSpot> logSpots(double minX, double maxX, double step) {
  //   final List<FlSpot> spots = [];

  //   for (var x = minX + 1e-6; x <= maxX; x += step) {
  //     spots.add(FlSpot(x, math.log(x)));
  //   }

  //   return spots;
  // }

  LineChartData toLineChart(double Function(double, dynamic) fun, Color color) {
    return LineChartData(
      functionChart: CustomFunctionChart.defaults(function: fun, color: color),
    );
  }

  double factorial(int n) {
    if (n < 0) throw ArgumentError('n >= 0');
    if (n <= 1) return 1.0;

    double result = 1.0;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  @override
  LineChartProperties getProps() {
    return LineChartProperties(
      data: [
        toLineChart((x, args) => math.pow(x, 2).toDouble(), Colors.blue),
        toLineChart((x, args) => x, Colors.orange),
        toLineChart(
          (x, args) => math.log(x) + 2,
          const Color.fromARGB(255, 187, 0, 255),
        ),
        toLineChart(
          (x, args) => factorial(x.toInt()).round().toDouble(),
          Colors.green,
        ),
        toLineChart((x, args) => 1, Colors.red),
      ],
      minX: 0,
      maxX: 10,
      minY: 0,
      maxY: 10,
    );
  }
}
