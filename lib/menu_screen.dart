import 'package:flutter/material.dart';
import 'package:matematix/chart/bar_chart/bar_chart_view.dart';
import 'package:matematix/chart/cartesian_coordinate_axis_chart/cartesian_coordinate_axis_chart_view.dart';
import 'package:matematix/chart/custom_cartesian_coordinate_axis_chart/custom_cartesian_coordinate_axis_painter.dart';
import 'package:matematix/chart/custom_chart/custom_chart_view.dart';
import 'package:matematix/chart/line_chart/line_chart_view.dart';
import 'package:matematix/example/algorithmic_complexities_chart.dart';
import 'package:matematix/example/average_monthly_temperatures_chart.dart';
import 'package:matematix/example/expenses_chart_example.dart';
import 'package:matematix/example/matura_2026_zadanie_24.dart';
import 'package:matematix/example/trigonometric_functions_chart.dart';
import 'package:matematix/example/two_rectangles.dart';

class ChartsMenuScreen extends StatelessWidget {
  const ChartsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wybierz wykres')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildTile(
            context,
            title: 'Funkcje matematyczne',
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartesianCoordinateAxisChartView(
                    TrigonometricFunctionsChart(),
                  ),
                ),
              );
            },
          ),
          _buildTile(
            context,
            title: 'Wydatki',
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BarChartView(ExpensesChart()),
                ),
              );
            },
          ),
          _buildTile(
            context,
            title: 'Średnia temperatur',
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      BarChartView(AverageMonthlyTemperaturesChart()),
                ),
              );
            },
          ),
          _buildTile(
            context,
            title: 'Złożoność algorytmów',
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LineChartView(AlgorithmicComplexitiesChart()),
                ),
              );
            },
          ),
          _buildTile(
            context,
            title: 'Przykład dwa prostokąty',
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CustomChartView(
                    size: const Size(900, 900),
                    painter: CustomCartesianCoordinateAxisPainter(
                      TwoRectanglesExample(),
                    ),
                  ),
                ),
              );
            },
          ),
          _buildTile(
            context,
            title: 'Matura 2026 Zadanie 24',
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CustomChartView(
                    size: const Size(900, 900),
                    painter: CustomCartesianCoordinateAxisPainter(
                      Matura2026Zadanie24(),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTile(
    BuildContext context, {
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color, color.withAlpha(7)],
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
