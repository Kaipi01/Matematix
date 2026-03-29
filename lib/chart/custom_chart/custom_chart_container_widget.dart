import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/abstract/custom_chart_painter.dart';
import 'package:matematix/chart/custom_chart/draw/draw_math.dart';

class CustomChartContainerWidget extends StatefulWidget {
  const CustomChartContainerWidget({
    super.key,
    required this.chartPainter,
    required this.size,
  });

  final CustomChartPainter chartPainter;
  final Size size;

  static const double INIT_SCALE = 20.0;
  static const double SCALE_FACTOR = 1;

  @override
  State<CustomChartContainerWidget> createState() =>
      _CustomChartContainerWidgetState();
}

class _CustomChartContainerWidgetState
    extends State<CustomChartContainerWidget> {
  final double _scaleFactor = CustomChartContainerWidget.SCALE_FACTOR;
  late double _width;
  late double _height;
  late Constraints _cons;
  double _scale = CustomChartContainerWidget.INIT_SCALE;

  void setConstraints(double scale) {
    _cons = Constraints(
      width: _width,
      height: _height,
      startPoint: Offset(0, 0),
      scale: scale,
    );
  }

  @override
  void initState() {
    super.initState();

    _width = widget.size.width;
    _height = widget.size.height;

    setConstraints(CustomChartContainerWidget.INIT_SCALE);
  }

  void _zoomOut() {
    setState(() {
      if (_scale + _scaleFactor < 200) _scale += _scaleFactor;
      setConstraints(_scale);
    });
  }

  void _zoomIn() {
    setState(() {
      if (_scale - _scaleFactor > 0) _scale -= _scaleFactor;
      setConstraints(_scale);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Przyciski zoom
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _zoomOut,
                  child: Text('-$_scaleFactor%'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _zoomIn,
                  child: Text("+$_scaleFactor%"),
                ),
              ],
            ),
          ),
          // Canvas geometrii
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints boxCons) {
                widget.chartPainter.setConstraints(_cons);

                // final mediaSize = MediaQuery.of(context).size;

                // _width = mediaSize.width;
                // _height = mediaSize.height;

                // _cons = Constraints(
                //   width: mediaSize.width,
                //   height: mediaSize.height,
                //   startPoint: Offset(0, 0),
                //   scale: _scale,
                // );

                return CustomPaint(
                  size: Size(_width, _height),
                  painter: widget.chartPainter as CustomPainter,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
