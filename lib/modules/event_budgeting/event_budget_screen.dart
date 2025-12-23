import 'package:flutter/material.dart';

class EventBudgetScreen extends StatefulWidget {
  const EventBudgetScreen({super.key});

  @override
  State<EventBudgetScreen> createState() => _EventBudgetScreenState();
}

class _EventBudgetScreenState extends State<EventBudgetScreen> {
  final List<Map<String, dynamic>> events = [];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  DateTime? _selectedDate;

  void _addEvent() {
    if (_titleController.text.isEmpty ||
        _budgetController.text.isEmpty ||
        _typeController.text.isEmpty ||
        _selectedDate == null) return;

    final newEvent = {
      'title': _titleController.text,
      'budget': double.tryParse(_budgetController.text) ?? 0,
      'type': _typeController.text,
      'date': _selectedDate,
    };

    setState(() {
      events.add(newEvent);
    });

    _titleController.clear();
    _budgetController.clear();
    _typeController.clear();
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
      appBar: AppBar(title: const Text('Event Budgeting')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Add New Event', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Event Title'),
            ),
            TextField(
              controller: _typeController,
              decoration: const InputDecoration(labelText: 'Event Type'),
            ),
            TextField(
              controller: _budgetController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Budget'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(_selectedDate == null
                    ? 'No Date Selected'
                    : 'Date: ${_selectedDate!.toLocal()}'.split(' ')[0]),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _pickDate,
                  child: const Text('Pick Date'),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _addEvent,
              child: const Text('Add Event'),
            ),
            const Divider(),
            const SizedBox(height: 8),
            const Text('Event Summary:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final event = events[index];
                  return ListTile(
                    title: Text(event['title']),
                    subtitle: Text('${event['type']} on ${event['date'].toLocal()}'.split(' ')[0]),
                    trailing: Text('₹${event['budget']}'),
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
