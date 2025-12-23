import 'package:flutter/material.dart';

class StockDistributionScreen extends StatefulWidget {
  const StockDistributionScreen({super.key});

  @override
  State<StockDistributionScreen> createState() => _StockDistributionScreenState();
}

class _StockDistributionScreenState extends State<StockDistributionScreen> {
  final List<Map<String, dynamic>> stockLogs = [];

  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  String _status = 'IN'; // 'IN' or 'OUT'
  DateTime? _selectedDate;

  void _addStock() {
    if (_itemController.text.isEmpty ||
        _quantityController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _selectedDate == null) return;

    final newStock = {
      'item': _itemController.text,
      'quantity': int.tryParse(_quantityController.text) ?? 0,
      'location': _locationController.text,
      'status': _status,
      'date': _selectedDate,
    };

    setState(() {
      stockLogs.add(newStock);
    });

    _itemController.clear();
    _quantityController.clear();
    _locationController.clear();
    _status = 'IN';
    _selectedDate = null;
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stock Distribution')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Add Stock Entry', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _itemController,
              decoration: const InputDecoration(labelText: 'Item Name'),
            ),
            TextField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantity'),
            ),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(labelText: 'Location'),
            ),
            DropdownButton<String>(
              value: _status,
              items: ['IN', 'OUT'].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _status = val);
              },
            ),
            Row(
              children: [
                Text(_selectedDate == null
                    ? 'No Date Selected'
                    : 'Date: ${_selectedDate!.toLocal()}'.split(' ')[0]),
                const SizedBox(width: 16),
                ElevatedButton(onPressed: _pickDate, child: const Text('Pick Date')),
              ],
            ),
            ElevatedButton(onPressed: _addStock, child: const Text('Add Stock')),
            const Divider(),
            const SizedBox(height: 8),
            const Text('Stock Logs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: stockLogs.length,
                itemBuilder: (context, index) {
                  final stock = stockLogs[index];
                  return ListTile(
                    title: Text(stock['item']),
                    subtitle: Text('${stock['status']} at ${stock['location']}'),
                    trailing: Text('Qty: ${stock['quantity']}'),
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
