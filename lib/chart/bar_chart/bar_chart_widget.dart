import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/bar_chart_data.dart';
import 'package:matematix/chart/bar_chart/bar_chart_properties.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class BarChartWidget extends StatefulWidget {
  final BarChartProperties props;

  const BarChartWidget({super.key, required this.props});

  @override
  State<BarChartWidget> createState() => _BarChartWidgetState();
}

class _BarChartWidgetState extends State<BarChartWidget> {
  List<CartesianSeries<BarChartData, String>> getSeries() {
    final BarChartProperties p = widget.props;
    final List<CartesianSeries<BarChartData, String>> series = [];
    final borderRadius = BorderRadius.circular(6);

    for (var i = 0; i < p.data.length; i++) {
      series.add(
        p.isVertical
            ? ColumnSeries<BarChartData, String>(
                dataSource: p.data[i],
                xValueMapper: (BarChartData data, _) => data.category,
                yValueMapper: (BarChartData data, _) => data.value,
                name: 'Dane',
                color: p.colors[i],
                borderRadius: borderRadius,
              )
            : BarSeries<BarChartData, String>(
                dataSource: p.data[i],
                xValueMapper: (BarChartData data, _) => data.category,
                yValueMapper: (BarChartData data, _) => data.value,
                name: 'Dane',
                color: p.colors[i],
                borderRadius: borderRadius,
              ),
      );
    }
    return series;
  }

  @override
  Widget build(BuildContext context) {
    final BarChartProperties p = widget.props;

    return SfCartesianChart(
      primaryXAxis: CategoryAxis(title: AxisTitle(text: p.labelX)),
      primaryYAxis: NumericAxis(
        minimum: p.minimum,
        maximum: p.maximum,
        interval: p.interval,
        title: AxisTitle(text: p.labelY),
      ),
      series: getSeries(),
    );
  }
}
