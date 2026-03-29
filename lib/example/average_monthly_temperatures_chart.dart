import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/abstract/bar_chart_draw.dart';
import 'package:matematix/chart/bar_chart/bar_chart_data.dart';
import 'package:matematix/chart/bar_chart/bar_chart_properties.dart';

class AverageMonthlyTemperaturesChart implements BarChartDraw {
  @override
  BarChartProperties getProps() {
    final List<List<BarChartData>> chartData = [];
    final List<List<double>> nycTemps = [
      [-2.6, -1.4, 4.8, 11.9, 17.8, 22.9, 25.4, 24.7, 20.1, 13.6, 7.2, 1.0],
      [-3.4, -2.1, 3.9, 10.8, 16.3, 21.7, 24.1, 23.8, 18.9, 12.4, 6.1, 0.2],
      [-0.8, 0.6, 6.9, 13.8, 19.9, 25.8, 28.9, 28.1, 23.4, 17.2, 10.9, 4.3],
    ];
    final List<String> months = [
      "Styczeń",
      "Luty",
      "Marzec",
      "Kwiecień",
      "Maj",
      "Czerwiec",
      "Lipiec",
      "Sierpień",
      "Wrzesień",
      "Październik",
      "Listopad",
      "Grudzień",
    ];

    for (var i = 0; i < nycTemps.length; i++) {
      final List<BarChartData> data = [];
      for (var j = 0; j < nycTemps[i].length; j++) {
        data.add(BarChartData(months[j], nycTemps[i][j]));
      }
      chartData.add(data);
    }

    return BarChartProperties(
      data: chartData,
      title: "Wykres średnich miesięcznych temperatur w Nowym Yorku",
      maximum: 30,
      interval: 5,
      minimum: -10,
      colors: [Colors.blue, Colors.green, Colors.red],
    );
  }
}
