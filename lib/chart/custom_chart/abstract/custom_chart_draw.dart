import 'package:matematix/chart/custom_chart/draw/draw_context.dart';

abstract interface class CustomChartDraw {
  void draw(DrawContext ctx);
  DisplayScale? getDisplayScale();
}
