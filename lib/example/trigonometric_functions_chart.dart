import 'package:flutter/material.dart';
import 'package:matematix/chart/cartesian_coordinate_axis_chart/abstract/cartesian_coordinate_axis_chart_draw.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';
import 'package:matematix/chart/line_chart/line_chart_data.dart';
import 'package:matematix/chart/line_chart/line_chart_properties.dart';
import 'dart:math' as math;

class TrigonometricFunctionsChart implements CartesianCoordinateAxisChartDraw {
  LineChartData toLineChart(double Function(double, dynamic) fun, Color color) {
    return LineChartData(
      functionChart: CustomFunctionChart.defaults(function: fun, color: color),
    );
  }

  @override
  LineChartProperties getProps() {
    return LineChartProperties(
      data: [
        toLineChart((x, args) => math.sin(x), Colors.blue),
        toLineChart((x, args) => math.cos(x), Colors.orange),
        toLineChart((x, args) => math.tan(x), Colors.green),
        toLineChart((x, args) => math.acos(x), Colors.red),
      ],
      minX: -2 * math.pi,
      maxX: 2 * math.pi,
      minY: -8,
      maxY: 8,
    );
  }
}
