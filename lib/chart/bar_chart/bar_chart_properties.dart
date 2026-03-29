import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/bar_chart_data.dart';

class BarChartProperties {
  final List<List<BarChartData>> data;
  final double minimum;
  final double maximum;
  final double interval;
  final List<Color> colors;
  final String title;
  final String labelX;
  final String labelY;
  final bool isVertical;

  BarChartProperties({
    required this.data,
    required this.minimum,
    required this.maximum,
    required this.colors,
    this.interval = 10,
    this.title = "",
    this.labelX = "",
    this.labelY = "",
    this.isVertical = true,
  });

  factory BarChartProperties.auto({
    required List<List<BarChartData>> data,
    required double maximum,
    required List<Color> colors,
    bool isVertical = true,
    String title = "",
    String labelX = "",
    String labelY = "",
  }) {
    return BarChartProperties(
      data: data,
      minimum: 0,
      maximum: maximum,
      interval: maximum / 25,
      colors: colors,
      isVertical: isVertical,
      title: title,
      labelX: labelX,
      labelY: labelY,
    );
  }
}
