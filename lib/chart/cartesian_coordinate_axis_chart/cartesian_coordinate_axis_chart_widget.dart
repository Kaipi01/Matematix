import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:matematix/chart/line_chart/line_chart_properties.dart';
import 'package:matematix/chart/line_chart/mapper.dart';

class CartesianCoordinateAxisChartWidget extends StatefulWidget {
  final LineChartProperties props;

  const CartesianCoordinateAxisChartWidget({super.key, required this.props});

  @override
  State<CartesianCoordinateAxisChartWidget> createState() =>
      _CartesianCoordinateAxisChartWidgetState();
}

class _CartesianCoordinateAxisChartWidgetState
    extends State<CartesianCoordinateAxisChartWidget> {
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
        borderData: FlBorderData(show: true),
        lineBarsData: [
          // oś Y: pionowa linia w x = 0
          LineChartBarData(
            spots: [for (var y = p.minY; y <= p.maxY; y += 0.1) FlSpot(0, y)],
            isCurved: false,
            barWidth: 1,
            color: const Color.fromARGB(255, 255, 255, 255),
            dotData: FlDotData(show: false),
            isStrokeCapRound: true,
          ),

          // oś X: pozioma linia w y = 0
          LineChartBarData(
            spots: [for (var x = p.minX; x <= p.maxX; x += 0.1) FlSpot(x, 0)],
            isCurved: false,
            barWidth: 1,
            color: const Color.fromARGB(255, 255, 255, 255),
            dotData: FlDotData(show: false),
            isStrokeCapRound: true,
          ),
          ...mapToLineChartData(widget.props),
        ],
      ),
    );
  }
}
