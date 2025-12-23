import 'package:flutter/material.dart';

class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  final List<Map<String, dynamic>> transactions = [];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  String _type = 'Income'; // Income or Expense

  void _addTransaction() {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

    final transaction = {
      'title': _titleController.text,
      'amount': double.tryParse(_amountController.text) ?? 0,
      'type': _type,
      'date': DateTime.now(),
    };

    setState(() {
      transactions.add(transaction);
    });

    _titleController.clear();
    _amountController.clear();
  }

  double get totalBalance {
    double balance = 0;
    for (var tx in transactions) {
      if (tx['type'] == 'Income') {
        balance += tx['amount'];
      } else {
        balance -= tx['amount'];
      }
    }
    return balance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finance Management')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Add Transaction', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            DropdownButton<String>(
              value: _type,
              items: const [
                DropdownMenuItem(value: 'Income', child: Text('Income')),
                DropdownMenuItem(value: 'Expense', child: Text('Expense')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _type = value);
              },
            ),

            ElevatedButton(
              onPressed: _addTransaction,
              child: const Text('Add'),
            ),
            const SizedBox(height: 16),
            Text('Total Balance: ₹${totalBalance.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18)),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final tx = transactions[index];
                  return ListTile(
                    title: Text(tx['title']),
                    subtitle: Text(tx['date'].toString()),
                    trailing: Text(
                      '${tx['type'] == 'Income' ? '+' : '-'} ₹${tx['amount']}',
                      style: TextStyle(
                        color: tx['type'] == 'Income' ? Colors.green : Colors.red,
                      ),
                    ),
                  );

                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
