import 'dart:math';

class SetRange {
  final num max;
  final num min;
  final num difference;

  SetRange(this.max, this.min, this.difference);
}

SetRange calculateSetRange(List<num> numbers) {
  num min = numbers[0];
  num max = numbers[0];
  final length = numbers.length;

  for (var i = 0; i < length; i++) {
    if (numbers[i] > max) {
      max = numbers[i];
    }
    if (numbers[i] < min) {
      min = numbers[i];
    }
  }
  return SetRange(max, min, max - min);
}

List<MapEntry<num, int>> calculateFrequency(List<num> numbers) {
  final length = numbers.length;
  Map<num, int> map = {};

  for (var i = 0; i < length; i++) {
    final entry = map[numbers[i]];

    if (entry != null) {
      map[numbers[i]] = entry + 1;
    } else {
      map[numbers[i]] = 1;
    }
  }
  return map.entries.toList();
}

List<MapEntry<num, int>> calculateDominant(List<num> numbers) {
  final length = numbers.length;
  final List<MapEntry<num, int>> result = [];
  int maxCount = 0;
  Map<num, int> map = {};

  for (var i = 0; i < length; i++) {
    final entry = map[numbers[i]];

    if (entry != null) {
      map[numbers[i]] = entry + 1;

      if (entry + 1 > maxCount) {
        maxCount = entry + 1;
      }
    } else {
      map[numbers[i]] = 1;
    }
  }

  for (var e in map.entries) {
    if (e.value == maxCount) {
      result.add(e);
    }
  }

  return result;
}

num calculateMedian(List<num> numbers) {
  final length = numbers.length;
  final halfLength = (length / 2).toInt();

  if (length == 1) {
    return numbers[0];
  }

  numbers.sort((a, b) => (a - b).toInt());

  if (length % 2 == 0) {
    return (numbers[halfLength - 1] + numbers[halfLength]) / 2;
  } else {
    return numbers[halfLength];
  }
}

num calculateMean(List<num> numbers) {
  num sum = 0;
  for (var n in numbers) {
    sum += n;
  }
  return sum / numbers.length;
}
