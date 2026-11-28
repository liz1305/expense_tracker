import 'package:material_ui/material_ui.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/transaction.dart';

// Colors for the chart slices. This must be OUTSIDE the class.
const List<Color> _chartColors = [
  Colors.teal,
  Colors.orange,
  Colors.purple,
  Colors.blue,
  Colors.pink,
  Colors.amber,
];

class DashboardScreen extends StatelessWidget {
  final List<Transaction> transactions;
  const DashboardScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    double income = 0;
    double expense = 0;
    final Map<String, double> byCategory = {};

    for (final t in transactions) {
      if (t.isExpense) {
        expense += t.amount;
        byCategory[t.category] = (byCategory[t.category] ?? 0) + t.amount;
      } else {
        income += t.amount;
      }
    }

    // biggest spending first
    final sorted = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              _SummaryCard(label: 'Income', value: income, color: Colors.green),
              _SummaryCard(label: 'Expenses', value: expense, color: Colors.red),
              _SummaryCard(label: 'Balance', value: income - expense, color: Colors.teal),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Spending by category',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (sorted.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No expenses yet.')),
            )
          else ...[
            // Donut chart
            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 55,
                  sectionsSpace: 2,
                  sections: [
                    for (int i = 0; i < sorted.length; i++)
                      PieChartSectionData(
                        value: sorted[i].value,
                        color: _chartColors[i % _chartColors.length],
                        radius: 50,
                        title: '${(sorted[i].value / expense * 100).toStringAsFixed(0)}%',
                        titleStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Legend
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                for (int i = 0; i < sorted.length; i++)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _chartColors[i % _chartColors.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(sorted[i].key),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 24),
            // Bars
            for (int i = 0; i < sorted.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(sorted[i].key),
                        Text(
                          '\$${sorted[i].value.toStringAsFixed(2)} '
                          '(${(sorted[i].value / expense * 100).toStringAsFixed(0)}%)',
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: sorted[i].value / expense,
                      minHeight: 10,
                      color: _chartColors[i % _chartColors.length],
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _SummaryCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Text(label),
              const SizedBox(height: 4),
              Text(
                '\$${value.toStringAsFixed(2)}',
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}