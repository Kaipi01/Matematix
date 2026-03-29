import 'package:matematix/chart/line_chart/line_chart_data.dart';

class LineChartProperties {
  final List<LineChartData> data;
  final double minX;
  final double maxX;
  final double minY;
  final double maxY;
  String title;

  LineChartProperties({
    required this.data,
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
    this.title = "",
  });
}
