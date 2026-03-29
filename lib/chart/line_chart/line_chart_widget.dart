import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:matematix/chart/line_chart/line_chart_properties.dart';
import 'package:matematix/chart/line_chart/mapper.dart';

class LineChartWidget extends StatefulWidget {
  final LineChartProperties props;

  const LineChartWidget({super.key, required this.props});

  @override
  State<LineChartWidget> createState() => _LineChartWidgetState();
}

class _LineChartWidgetState extends State<LineChartWidget> {
  @override
  Widget build(BuildContext context) {
    final p = widget.props;

    return LineChart(
      LineChartData(
        clipData: FlClipData.all(),
        minX: p.minX,
        maxX: p.maxX,
        minY: p.minY,
        maxY: p.maxY,

        gridData: FlGridData(show: true),

        titlesData: FlTitlesData(
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),

        borderData: FlBorderData(show: true),
        lineBarsData: mapToLineChartData(widget.props),
      ),
    );
  }
}
