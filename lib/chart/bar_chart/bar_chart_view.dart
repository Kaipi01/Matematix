import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/abstract/bar_chart_draw.dart';
import 'package:matematix/chart/bar_chart/bar_chart_widget.dart';

class BarChartView extends StatelessWidget {
  final BarChartDraw chart;

  const BarChartView(this.chart, {super.key});

  @override
  Widget build(BuildContext context) {
    final props = chart.getProps();

    return Scaffold(
      appBar: AppBar(title: Text(props.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BarChartWidget(props: props),
      ),
    );
  }
}
