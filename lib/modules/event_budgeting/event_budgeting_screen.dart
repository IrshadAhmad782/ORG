import 'package:flutter/material.dart';

class EventBudgetingScreen extends StatelessWidget {
  const EventBudgetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Budgeting'),
      ),
      body: const Center(
        child: Text('Event Budgeting Screen'),
      ),
    );
  }
}
