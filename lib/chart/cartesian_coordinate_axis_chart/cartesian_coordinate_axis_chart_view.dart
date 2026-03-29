import 'package:flutter/material.dart';
import 'package:matematix/chart/cartesian_coordinate_axis_chart/abstract/cartesian_coordinate_axis_chart_draw.dart';
import 'package:matematix/chart/cartesian_coordinate_axis_chart/cartesian_coordinate_axis_chart_widget.dart';

class CartesianCoordinateAxisChartView extends StatelessWidget {
  final CartesianCoordinateAxisChartDraw chart;

  const CartesianCoordinateAxisChartView(this.chart, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = chart.getProps();

    return Scaffold(
      appBar: AppBar(title: Text(p.title)),
      body: Center(
        child: AspectRatio(
          aspectRatio: 2.0,
          child: CartesianCoordinateAxisChartWidget(props: p),
        ),
      ),
    );
  }
}
