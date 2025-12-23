import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Export')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text('Select Report Type', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                // Handle Expense Report
              },
              child: const Text('Monthly Expenses Report'),
            ),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                // Handle Stock Report
              },
              child: const Text('Monthly Stock Report'),
            ),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                // Handle Students Report
              },
              child: const Text('Assisted Students Report'),
            ),
            const SizedBox(height: 24),

            const Text('Export Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                // Export to PDF
              },
              child: const Text('Export as PDF'),
            ),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                // Export to Excel
              },
              child: const Text('Export as Excel'),
            ),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                // Export to CSV
              },
              child: const Text('Export as CSV'),
            ),
          ],
        ),
      ),
    );
  }
}
