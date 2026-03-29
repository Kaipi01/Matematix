import 'dart:ui';

class FunctionDomain {
  final double minX, maxX;
  final double minY, maxY;

  const FunctionDomain({
    required this.minX,
    required this.maxX,
    required this.minY,
    required this.maxY,
  });

  factory FunctionDomain.infinity() {
    return const FunctionDomain(
      minX: double.infinity,
      maxX: double.infinity,
      minY: double.infinity,
      maxY: double.infinity,
    );
  }
}

class SquareFunctionCoefficients {
  final double a, b, c;
  SquareFunctionCoefficients({
    required this.a,
    required this.b,
    required this.c,
  });
}

class SlopeEquationValues {
  final double a;
  final double b;
  SlopeEquationValues(this.a, this.b);
}

class RectangleVertices {
  final Offset a, b, c, d;
  RectangleVertices({
    required this.a,
    required this.b,
    required this.c,
    required this.d,
  });
}

double linearFunction(double a, double x, double b) => a * x + b;

// funkcja Collatza
List<int> collatzSequence(int start) {
  final List<int> sequence = [start];
  while (sequence.last != 1) {
    final int n = sequence.last;
    if (n.isEven) {
      sequence.add(n ~/ 2);
    } else {
      sequence.add(3 * n + 1);
    }
  }
  return sequence;
}
