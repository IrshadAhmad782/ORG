import 'package:flutter/material.dart';

class AssistedStudentsScreen extends StatefulWidget {
  const AssistedStudentsScreen({super.key});

  @override
  State<AssistedStudentsScreen> createState() => _AssistedStudentsScreenState();
}

class _AssistedStudentsScreenState extends State<AssistedStudentsScreen> {
  final List<Map<String, dynamic>> students = [];
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _cityController = TextEditingController();
  final _courseController = TextEditingController();
  String _gender = 'Male';

  void _addStudent() {
    if (_nameController.text.isEmpty ||
        _ageController.text.isEmpty ||
        _cityController.text.isEmpty ||
        _courseController.text.isEmpty) return;

    final newStudent = {
      'name': _nameController.text,
      'gender': _gender,
      'age': int.tryParse(_ageController.text) ?? 0,
      'city': _cityController.text,
      'course': _courseController.text,
    };

    setState(() {
      students.add(newStudent);
    });

    _nameController.clear();
    _ageController.clear();
    _cityController.clear();
    _courseController.clear();
    _gender = 'Male';
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, int> cityCount = {};
    for (var s in students) {
      cityCount[s['city']] = (cityCount[s['city']] ?? 0) + 1;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Assisted Students Tracking')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Add New Student', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            DropdownButton<String>(
              value: _gender,
              onChanged: (val) => setState(() => _gender = val!),
              items: ['Male', 'Female']
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
            ),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Age'),
            ),
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(labelText: 'City'),
            ),
            TextField(
              controller: _courseController,
              decoration: const InputDecoration(labelText: 'Course/Program'),
            ),
            ElevatedButton(onPressed: _addStudent, child: const Text('Add Student')),
            const Divider(),
            const SizedBox(height: 8),
            const Text('City-wise Count', style: TextStyle(fontWeight: FontWeight.bold)),
            ...cityCount.entries.map((e) => ListTile(
              title: Text(e.key),
              trailing: Text('${e.value} student(s)'),
            )),
            const Divider(),
            const Text('Student List'),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final s = students[index];
                  return ListTile(
                    title: Text(s['name']),
                    subtitle: Text('${s['gender']}, ${s['age']} - ${s['course']}'),
                    trailing: Text(s['city']),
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
