import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:matematix/math/functions.dart';

class InteractiveCollatzSequenceLineChartModule extends StatefulWidget {
  const InteractiveCollatzSequenceLineChartModule({super.key});

  @override
  State<InteractiveCollatzSequenceLineChartModule> createState() =>
      _InteractiveCollatzSequenceLineChartModuleState();
}

class _InteractiveCollatzSequenceLineChartModuleState
    extends State<InteractiveCollatzSequenceLineChartModule> {
  int _startValue = 12;

  List<int> get _collatz => collatzSequence(_startValue);

  List<FlSpot> get _spots {
    return _collatz.asMap().entries.map((entry) {
      final int x = entry.key; // krok
      final int y = entry.value; // wartość
      return FlSpot(x.toDouble(), y.toDouble());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ciąg Collatza')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Początkowa liczba:'),
                Slider(
                  min: 2,
                  max: 100,
                  divisions: 98,
                  value: _startValue.toDouble(),
                  onChanged: (value) {
                    setState(() {
                      _startValue = value.toInt();
                    });
                  },
                ),
                Text(
                  'Ciąg: $_startValue → ${_collatz.join(" → ")}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: _spots.length > 1 ? _spots.last.x : 1,
                  minY: 1,
                  maxY: _spots.isEmpty
                      ? 10
                      : (_spots.map((s) => s.y).reduce(math.max) + 10),

                  gridData: FlGridData(show: true),
                  // titlesData: FlTitlesData(
                  //   bottomTitles: AxisTitles(
                  //     sideTitles: SideTitles(
                  //       showTitles: true,
                  //       interval: 1,
                  //       getTitlesWidget: (value, meta) {
                  //         return Text(value.toInt().toString());
                  //       },
                  //     ),
                  //   ),
                  //   leftTitles: AxisTitles(
                  //     sideTitles: SideTitles(
                  //       showTitles: true,
                  //       interval: 10,
                  //       reservedSize: 40,
                  //       getTitlesWidget: (value, meta) {
                  //         return Text(value.toInt().toString());
                  //       },
                  //     ),
                  //   ),
                  // ),
                  borderData: FlBorderData(show: true),

                  lineBarsData: [
                    LineChartBarData(
                      spots: _spots,
                      isCurved: true,
                      barWidth: 2,
                      color: Colors.blue,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 3,
                            strokeWidth: 2,
                            strokeColor: Colors.blue,
                            color: Colors.white,
                          );
                        },
                      ),
                      isStrokeCapRound: true,
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.blue.withAlpha(15),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
