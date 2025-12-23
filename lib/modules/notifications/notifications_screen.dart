import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifications = [
      {'title': 'New Event Added', 'body': 'Event: Career Workshop in Lahore'},
      {'title': 'Stock Running Low', 'body': 'Printer Paper is below threshold'},
      {'title': 'New Student Added', 'body': 'Student: Ayesha Khan, Karachi'},
      {'title': 'Daily Summary', 'body': '3 Events | 10 Tasks Completed'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(notification['title'] ?? ''),
              subtitle: Text(notification['body'] ?? ''),
            ),
          );
        },
      ),
    );
  }
}
