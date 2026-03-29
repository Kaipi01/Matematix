import 'package:flutter/material.dart';
import 'package:matematix/chart/custom_chart/draw/draw_context.dart';
import 'package:matematix/math/functions.dart';

class Constraints {
  final double width;
  final double height;
  final Offset startPoint;
  final double scale;

  const Constraints({
    required this.width,
    required this.height,
    required this.startPoint,
    required this.scale,
  });
}

class ChartDrawValues {
  final int width;
  final int height;
  final int startX;
  final int startY;
  final int centerX;
  final int centerY;
  final int scaleX;
  final int scaleY;

  ChartDrawValues({
    required this.width,
    required this.height,
    required this.startX,
    required this.startY,
    required this.centerX,
    required this.centerY,
    required this.scaleX,
    required this.scaleY,
  });

  factory ChartDrawValues.fromConstraints(Constraints cons) {
    final int width = cons.width.toInt();
    final int height = cons.height.toInt();
    final int startX = cons.startPoint.dx.toInt();
    final int startY = cons.startPoint.dy.toInt();
    final int centerX = (width ~/ 2) + startX;
    final int centerY = (height ~/ 2) + startY;
    final int scaleX = (height / cons.scale).toInt();
    final int scaleY = (width / cons.scale).toInt();

    return ChartDrawValues(
      width: width,
      height: height,
      startX: startX,
      startY: startY,
      centerX: centerX,
      centerY: centerY,
      scaleX: scaleX,
      scaleY: scaleY,
    );
  }
}

class LinearFunctionChart {
  final double Function(double a, double x, double b) function;
  final double a;
  final double b;
  final Color color;

  LinearFunctionChart({
    required this.function,
    required this.a,
    required this.b,
    required this.color,
  });
}

class SquareFunctionChart {
  final double Function(SquareFunctionCoefficients coefs, double x) function;
  final Offset vertex;
  final SquareFunctionCoefficients coefficients;
  final Color color;
  final double delta;
  final String label;

  SquareFunctionChart({
    required this.function,
    required this.vertex,
    required this.coefficients,
    required this.color,
    required this.delta,
    required this.label,
  });
}

class CustomFunctionChart {
  final double Function(double x, dynamic args) function;
  final dynamic functionArgs;
  final FunctionDomain domain;
  final Color color;
  final double strokeWidth;

  CustomFunctionChart({
    required this.function,
    required this.color,
    required this.domain,
    this.functionArgs,
    this.strokeWidth = 2.0,
  });

  factory CustomFunctionChart.defaults({
    required double Function(double x, dynamic args) function,
    required Color color,
  }) {
    return CustomFunctionChart(
      function: function,
      color: color,
      domain: FunctionDomain.infinity(),
      functionArgs: null,
      strokeWidth: 2.0,
    );
  }
}

double valToScreenX(Constraints cons, double x) {
  return x * (cons.width / cons.scale);
}

double valToScreenY(Constraints cons, double x) {
  return x * (cons.height / cons.scale);
}

void drawLine(DrawContext ctx, Offset p1, Offset p2, Color color) {
  final linePaint = Paint()
    ..color = color
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  final Offset p1Screen = ctx.mapToScreen(ctx.cons, p1);
  final Offset p2Screen = ctx.mapToScreen(ctx.cons, p2);
  ctx.canvas.drawLine(p2Screen, p1Screen, linePaint);
}

void drawLabeledPoint(DrawContext ctx, Offset p, String label, Color color) {
  drawPoint(ctx, p, color);
  drawText(ctx, p, label, 16, color);
}

void drawPoint(DrawContext ctx, Offset p, Color color) {
  final Offset sp = ctx.mapToScreen(ctx.cons, p);

  final paint = Paint()
    ..color = color
    ..style = PaintingStyle.fill;

  ctx.canvas.drawCircle(sp, 4, paint);
}

void drawTextAbsolute(
  DrawContext ctx,
  Offset p,
  String text,
  double fontSize,
  Color color,
) {
  ctx.textPainter.text = TextSpan(
    text: text,
    style: TextStyle(color: color, fontSize: fontSize),
  );
  ctx.textPainter.layout();
  ctx.textPainter.paint(ctx.canvas, p);
}

void drawText(
  DrawContext ctx,
  Offset p,
  String text,
  double fontSize,
  Color color,
) {
  final Offset offset = Offset(ctx.cons.scale / 100.0, ctx.cons.scale / 100.0);
  final Offset labelPos = ctx.mapToScreen(
    ctx.cons,
    Offset(p.dx + offset.dx, p.dy + offset.dy),
  );

  ctx.textPainter.text = TextSpan(
    text: text,
    style: TextStyle(color: color, fontSize: fontSize),
  );
  ctx.textPainter.layout();
  ctx.textPainter.paint(ctx.canvas, labelPos);
}

void drawChartGrid(DrawContext ctx, ChartDrawValues v, Color gridColor) {
  // Siateczka
  final gridPaint = Paint()
    ..color = gridColor
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.square;

  // Linie poziome
  for (int i = 0; i < v.height; i += v.scaleX) {
    ctx.canvas.drawLine(
      Offset(v.startX.toDouble(), (v.startY + i).toDouble()),
      Offset((v.startX + v.width).toDouble(), (v.startY + i).toDouble()),
      gridPaint,
    );
  }
  // Linie pionowe
  for (int i = 0; i < v.width; i += v.scaleY) {
    ctx.canvas.drawLine(
      Offset((v.startX + i).toDouble(), v.startY.toDouble()),
      Offset((v.startX + i).toDouble(), (v.startY + v.height).toDouble()),
      gridPaint,
    );
  }
}

void drawCartesianCoordinateAxisChart(
  DrawContext ctx,
  Color mainColor,
  Color gridColor,
) {
  final Constraints cons = ctx.cons;
  final v = ChartDrawValues.fromConstraints(cons);

  drawChartGrid(ctx, v, gridColor);
  drawChartMainAxisLines(ctx, mainColor, v);
  drawCoordinateAxisChartNumbers(ctx, v);
}

void drawChartLineNumbersX(
  DrawContext ctx,
  ChartDrawValues v,
  double fontSize,
) {
  final Constraints cons = ctx.cons;
  final double fontMarginX = -0.45 - (cons.scale / 100);

  for (int i = 0; i < cons.width / cons.scale; i++) {
    final double showVal = i * ctx.displayScale.x;

    drawText(
      ctx,
      Offset(i.toDouble() - 0.2, fontMarginX),
      showVal.toStringAsFixed(ctx.displayScale.fractionDigits),
      fontSize,
      Colors.white,
    );
  }
}

void drawChartLineNumbersY(
  DrawContext ctx,
  ChartDrawValues v,
  double fontSize,
) {
  final Constraints cons = ctx.cons;
  final double fontMarginY = -0.5 - (cons.scale / 100);

  for (int i = 0; i < cons.height / cons.scale; i++) {
    final double showVal = i * ctx.displayScale.y;
    if (showVal == 0) continue;

    drawText(
      ctx,
      Offset(fontMarginY, i.toDouble()),
      showVal.toStringAsFixed(ctx.displayScale.fractionDigits),
      fontSize,
      Colors.white,
    );
  }
}

void drawChartLineNumbers(DrawContext ctx, ChartDrawValues v) {
  final fontSize = 12 - (ctx.cons.scale / 100);

  drawChartLineNumbersX(ctx, v, fontSize);
  drawChartLineNumbersY(ctx, v, fontSize);
}

void drawChartLineMainLines(DrawContext ctx, ChartDrawValues v, Color color) {
  final mainPaint = Paint()
    ..color = color
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke;

  ctx.canvas.drawLine(
    Offset(v.startX.toDouble(), v.height.toDouble()),
    Offset((v.startX + v.width).toDouble(), v.height.toDouble()),
    mainPaint,
  );
  ctx.canvas.drawLine(
    Offset(0, v.startY.toDouble()),
    Offset(0, (v.startY + v.height).toDouble()),
    mainPaint,
  );
}

void drawChartMainAxisLines(
  DrawContext ctx,
  Color mainColor,
  ChartDrawValues v,
) {
  // Główne osie
  final mainPaint = Paint()
    ..color = mainColor
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke;

  ctx.canvas.drawLine(
    Offset(v.startX.toDouble(), v.centerY.toDouble()),
    Offset((v.startX + v.width).toDouble(), v.centerY.toDouble()),
    mainPaint,
  );
  ctx.canvas.drawLine(
    Offset(v.centerX.toDouble(), v.startY.toDouble()),
    Offset(v.centerX.toDouble(), (v.startY + v.height).toDouble()),
    mainPaint,
  );
}

void drawCoordinateAxisChartNumbers(DrawContext ctx, ChartDrawValues v) {
  final Constraints cons = ctx.cons;

  final fontSize = 14 - (cons.scale / 10);
  final fontMargin = 5 - (cons.scale / 10);
  final int fixValX = ((v.width / 2) / v.scaleX).toInt();
  final int fixValY = ((v.height / 2) / v.scaleY).toInt();

  for (int i = 0; i < v.width; i += v.scaleX) {
    final double showVal = ((i / v.scaleX) - fixValX) * ctx.displayScale.x;

    ctx.textPainter.text = TextSpan(
      text: showVal.toStringAsFixed(ctx.displayScale.fractionDigits),
      style: TextStyle(color: Colors.white, fontSize: fontSize),
    );

    ctx.textPainter.layout();
    ctx.textPainter.paint(
      ctx.canvas,
      Offset(i + fontMargin, v.centerY + fontMargin),
    );
  }
  for (int i = 0; i < v.height; i += v.scaleY) {
    final double showVal =
        (-1 * ((i / v.scaleY) - fixValY)) * ctx.displayScale.y;
    if (showVal == 0) {
      continue;
    }
    ctx.textPainter.text = TextSpan(
      text: showVal.toStringAsFixed(ctx.displayScale.fractionDigits),
      style: TextStyle(color: Colors.white, fontSize: fontSize),
    );
    ctx.textPainter.layout();
    ctx.textPainter.paint(
      ctx.canvas,
      Offset(v.centerX + fontMargin, i - fontMargin),
    );
  }
}

void drawCustomCircle(DrawContext ctx, Offset S, double r, Color color) {
  final Offset sScreen = ctx.mapToScreen(ctx.cons, S);
  final double rScreen = valToScreenX(ctx.cons, r);
  final paint = Paint()..color = color;
  ctx.canvas.drawCircle(sScreen, rScreen, paint);
}

void drawCustomCircleBorder(DrawContext ctx, Offset S, double r, Color color) {
  final Offset sScreen = ctx.mapToScreen(ctx.cons, S);
  final double rScreen = valToScreenX(ctx.cons, r);
  final Paint paint = Paint()
    ..color = color
    ..style = PaintingStyle
        .stroke // otwarta obwódka
    ..strokeWidth = 4;

  // środek w środku widżetu
  //   final Offset center = Offset(size.width / 2, size.height / 2);
  //   final double radius = 100.0; // promień w pikselach

  ctx.canvas.drawCircle(sScreen, rScreen, paint);
}

void drawCustomRectangleLines(
  DrawContext ctx,
  RectangleVertices rv,
  Color color,
) {
  final Constraints cons = ctx.cons;
  final Canvas canvas = ctx.canvas;
  final paint = Paint()
    ..color = color
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  final Offset p1 = ctx.mapToScreen(cons, rv.a);
  final Offset p2 = ctx.mapToScreen(cons, rv.b);
  final Offset p3 = ctx.mapToScreen(cons, rv.c);
  final Offset p4 = ctx.mapToScreen(cons, rv.d);

  canvas.drawLine(p1, p2, paint);
  canvas.drawLine(p4, p3, paint);
  canvas.drawLine(p1, p4, paint);
  canvas.drawLine(p2, p3, paint);
}

void drawCustomRectangle(
  DrawContext ctx,
  Offset start,
  Offset size,
  Color color,
) {
  final Constraints cons = ctx.cons;
  final Canvas canvas = ctx.canvas;
  final Offset startScreen = ctx.mapToScreen(cons, start);
  final Rect rect = Rect.fromLTWH(
    startScreen.dx,
    startScreen.dy,
    valToScreenX(cons, size.dx),
    valToScreenX(cons, size.dy),
  );

  final paint = Paint()
    ..color = color
    ..style = PaintingStyle.fill;

  canvas.drawRect(rect, paint);
}

void drawCustomTriangleLines(
  DrawContext ctx,
  Offset a,
  Offset b,
  Offset c,
  Color color,
) {
  final Constraints cons = ctx.cons;
  final Canvas canvas = ctx.canvas;
  final paint = Paint()
    ..color = color
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  final Offset sa = ctx.mapToScreen(cons, a);
  final Offset sb = ctx.mapToScreen(cons, b);
  final Offset sc = ctx.mapToScreen(cons, c);

  canvas.drawLine(sa, sb, paint);
  canvas.drawLine(sb, sc, paint);
  canvas.drawLine(sc, sa, paint);
}

void drawLinearFunctionChart(DrawContext ctx, LinearFunctionChart chart) {
  final Constraints cons = ctx.cons;
  final paint = Paint()
    ..color = chart.color
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  final double scale = cons.scale;
  final Offset start = Offset(-scale, chart.function(chart.a, -scale, chart.b));
  final Offset end = Offset(scale, chart.function(chart.a, scale, chart.b));

  final Offset startScreen = ctx.mapToScreen(cons, start);
  final Offset endScreen = ctx.mapToScreen(cons, end);

  ctx.canvas.drawLine(startScreen, endScreen, paint);
}

void drawSquareFunctionChart(DrawContext ctx, SquareFunctionChart squareFun) {
  drawLabeledPoint(ctx, squareFun.vertex, squareFun.label, squareFun.color);

  final paint = Paint()
    ..color = squareFun.color
    ..strokeWidth = 1
    ..style = PaintingStyle.stroke;

  const double step = 0.01;
  Offset? prevPoint;
  Constraints cons = ctx.cons;
  bool first = true;

  for (double x = -cons.scale; x <= cons.scale; x += step) {
    final double y = squareFun.function(squareFun.coefficients, x);
    final Offset point = Offset(x, y);
    final Offset screenPoint = ctx.mapToScreen(cons, point);

    if (screenPoint.dx >= 0 &&
        screenPoint.dx <= cons.width &&
        screenPoint.dy >= 0 &&
        screenPoint.dy <= cons.height) {
      if (!first && prevPoint != null) {
        ctx.canvas.drawLine(prevPoint, screenPoint, paint);
      }
      prevPoint = screenPoint;
      first = false;
    }
  }
}

void drawCustomFunctionChart(DrawContext ctx, CustomFunctionChart fun) {
  final Constraints cons = ctx.cons;
  final paint = Paint()
    ..color = fun.color
    ..strokeWidth = 2
    ..style = PaintingStyle.stroke;

  Offset? prevPoint;
  bool first = true;

  for (double x = -cons.scale; x <= cons.scale; x += 0.01) {
    final double y = fun.function(x, fun.functionArgs);

    if (y.isNaN) {
      return;
    }

    final Offset point = Offset(x, y);

    final minX = fun.domain.minX == double.infinity
        ? (-1 * cons.width)
        : fun.domain.minX;
    final maxX = fun.domain.maxX == double.infinity
        ? cons.width
        : fun.domain.maxX;
    final minY = fun.domain.minY == double.infinity
        ? (-1 * cons.height)
        : fun.domain.minY;
    final maxY = fun.domain.maxY == double.infinity
        ? cons.height
        : fun.domain.maxY;

    if (point.dx >= minX &&
        point.dx <= maxX &&
        point.dy >= minY &&
        point.dy <= maxY) {
      final Offset screenPoint = ctx.mapToScreen(cons, point);

      if (!first &&
          screenPoint.dx >= 0 &&
          screenPoint.dx <= cons.width &&
          screenPoint.dy >= 0 &&
          screenPoint.dy <= cons.height) {
        ctx.canvas.drawLine(prevPoint!, screenPoint, paint);
      }
      prevPoint = screenPoint;
      first = false;
    }
  }
}
