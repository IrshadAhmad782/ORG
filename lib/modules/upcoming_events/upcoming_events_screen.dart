import 'package:flutter/material.dart';

class UpcomingEventsScreen extends StatefulWidget {
  const UpcomingEventsScreen({super.key});

  @override
  State<UpcomingEventsScreen> createState() => _UpcomingEventsScreenState();
}

class _UpcomingEventsScreenState extends State<UpcomingEventsScreen> {
  final List<Map<String, dynamic>> events = [];

  final _titleController = TextEditingController();
  final _cityController = TextEditingController();
  final _locationController = TextEditingController();
  final _coordinatorController = TextEditingController();
  DateTime? _selectedDate;

  void _addEvent() {
    if (_titleController.text.isEmpty ||
        _cityController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _coordinatorController.text.isEmpty ||
        _selectedDate == null) return;

    final newEvent = {
      'title': _titleController.text,
      'city': _cityController.text,
      'location': _locationController.text,
      'coordinator': _coordinatorController.text,
      'date': _selectedDate,
    };

    setState(() {
      events.add(newEvent);
    });

    _titleController.clear();
    _cityController.clear();
    _locationController.clear();
    _coordinatorController.clear();
    _selectedDate = null;
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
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
      appBar: AppBar(title: const Text('Upcoming Events')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Add New Event', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Event Title'),
            ),
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(labelText: 'City'),
            ),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(labelText: 'Location'),
            ),
            TextField(
              controller: _coordinatorController,
              decoration: const InputDecoration(labelText: 'Coordinator'),
            ),
            Row(
              children: [
                Text(_selectedDate == null
                    ? 'No Date Chosen'
                    : 'Date: ${_selectedDate!.toLocal()}'.split(' ')[0]),
                const SizedBox(width: 16),
                ElevatedButton(onPressed: _pickDate, child: const Text('Pick Date')),
              ],
            ),
            ElevatedButton(onPressed: _addEvent, child: const Text('Add Event')),
            const Divider(),
            const Text('Upcoming Events', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final e = events[index];
                  return ListTile(
                    title: Text(e['title']),
                    subtitle: Text('${e['city']} - ${e['location']}'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${e['coordinator']}'),
                        Text('${e['date'].toLocal()}'.split(' ')[0]),
                      ],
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
