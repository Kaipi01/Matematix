import 'package:flutter/material.dart';
import 'package:matematix/chart/line_chart/abstract/line_chart_draw.dart';
import 'package:matematix/chart/line_chart/line_chart_widget.dart';

class LineChartView extends StatelessWidget {
  final LineChartDraw chart;

  const LineChartView(this.chart, {super.key});

  @override
  Widget build(BuildContext context) {
    final props = chart.getProps();

    return Scaffold(
      appBar: AppBar(title: Text(props.title)),
      body: Center(
        child: AspectRatio(
          aspectRatio: 2.0,
          child: LineChartWidget(props: props),
        ),
      ),
    );
  }
}
