import 'package:fl_chart/fl_chart.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';
import 'package:matematix/chart/line_chart/line_chart_properties.dart';

List<LineChartBarData> mapToLineChartData(LineChartProperties p) {
  final List<LineChartBarData> list = [];

  for (var i = 0; i < p.data.length; i++) {
    final CustomFunctionChart funChart = p.data[i].functionChart;
    final List<FlSpot> spots = [];
    final minX = funChart.domain.minX == double.infinity
        ? p.minX
        : funChart.domain.minX;
    final maxX = funChart.domain.maxX == double.infinity
        ? p.maxX
        : funChart.domain.maxX;

    for (var x = minX + 1e-6; x <= maxX; x += 1) {
      final y = funChart.function(x, funChart.functionArgs);

      spots.add(FlSpot(x, y));
    }

    print(funChart.strokeWidth);

    list.add(
      LineChartBarData(
        spots: spots,
        isCurved: p.data[i].isCurved,
        barWidth: funChart.strokeWidth,
        color: funChart.color,
        dotData: FlDotData(show: false),
        curveSmoothness: p.data[i].curveSmoothness,
        // isStrokeCapRound: true,
        aboveBarData: BarAreaData(
          show: p.data[i].aboveBarColor != null,
          color: p.data[i].aboveBarColor,
        ),
        belowBarData: BarAreaData(
          show: p.data[i].belowBarColor != null,
          color: p.data[i].belowBarColor,
        ),
      ),
    );
  }

  return list;
}
