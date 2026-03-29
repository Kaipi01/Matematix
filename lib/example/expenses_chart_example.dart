import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/abstract/bar_chart_draw.dart';
import 'package:matematix/chart/bar_chart/bar_chart_data.dart';
import 'package:matematix/chart/bar_chart/bar_chart_properties.dart';

class ExpensesChart implements BarChartDraw {
  @override
  BarChartProperties getProps() {
    final List<List<BarChartData>> chartData = [
      [
        BarChartData("TV", 100),
        BarChartData("Internet", 50),
        BarChartData("Jedzenie", 700),
        BarChartData("Karnet", 150),
        BarChartData("Inne", 300),
        BarChartData("Czynsz", 2000),
      ],
    ];

    return BarChartProperties.auto(
      data: chartData,
      title: "Wydatki Styczeń",
      maximum: 2500,
      colors: [Colors.blue],
      isVertical: false,
    );
  }
}
