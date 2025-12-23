import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class VisualDashboardScreen extends StatelessWidget {
  const VisualDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visual Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Monthly Expenses', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 200, child: _buildBarChart()),

            const SizedBox(height: 24),
            const Text('Stock Status', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 200, child: _buildPieChart()),

            const SizedBox(height: 24),
            const Text('Students Per City', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 200, child: _buildLineChart()),

            const SizedBox(height: 24),
            const Text("Today's Summary", style: TextStyle(fontWeight: FontWeight.bold)),
            const Card(
              child: ListTile(
                title: Text('3 Events, 12 Tasks Completed'),
                subtitle: Text('4 stock items low, 2 new students added'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 5000, color: Colors.blue)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 3000, color: Colors.green)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 4000, color: Colors.orange)]),
        ],
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                const labels = ['Jan', 'Feb', 'Mar'];
                return Text(labels[value.toInt()]);
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPieChart() {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(value: 40, color: Colors.green, title: 'Available'),
          PieChartSectionData(value: 20, color: Colors.red, title: 'Low Stock'),
        ],
      ),
    );
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            color: Colors.purple,
            spots: [
              const FlSpot(0, 5),
              const FlSpot(1, 8),
              const FlSpot(2, 6),
              const FlSpot(3, 10),
            ],
          ),
        ],
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                const labels = ['A', 'B', 'C', 'D'];
                return Text(labels[value.toInt()]);
              },
            ),
          ),
        ),
      ),
    );
  }
}
