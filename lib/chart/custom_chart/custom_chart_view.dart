import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_painter.dart';
import 'package:matematix/chart/custom_chart/custom_chart_container_widget.dart';

class CustomChartView extends StatelessWidget {
  final Size size;
  final CustomChartPainter painter;

  const CustomChartView({super.key, required this.size, required this.painter});
  // static const double WIDTH = 900;
  // static const double HEIGHT = 900;

  @override
  Widget build(BuildContext context) {
    return CustomChartContainerWidget(size: size, chartPainter: painter);
    // final example = TwoRectanglesExample();
    // final chart = Matura2026Zadanie24();

    // return CustomChartContainerWidget(
    //   size: Size(CustomChartView.WIDTH, CustomChartView.HEIGHT),
    //   chartPainter: CustomCartesianCoordinateAxisPainter(
    //     chart.draw,
    //     chart.getDisplayScale(),
    //   ),
    // );
  }
}
