import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OMS'),
        backgroundColor: Colors.deepPurple,
      ),
      body:  GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: const [
          DashboardCard(
            icon: Icons.people,
            label: 'Employee System',
            color: Colors.blue,
            routeName: '/employee-login',
          ),
          DashboardCard(
            icon: Icons.attach_money,
            label: 'Finance',
            color: Colors.green,
            routeName: '/finance',
          ),
          DashboardCard(
            icon: Icons.event,
            label: 'Event Budget',
            color: Colors.orange,
            routeName: '/event-budgeting',
          ),
          DashboardCard(
            icon: Icons.inventory,
            label: 'Stock',
            color: Colors.purple,
            routeName: '/stock',
          ),
          DashboardCard(
            icon: Icons.school,
            label: 'Students',
            color: Colors.teal,
            routeName: '/students',
          ),
          DashboardCard(
            icon: Icons.location_on,
            label: 'Upcoming Events',
            color: Colors.redAccent,
            routeName: '/upcoming-events',
          ),
          DashboardCard(
            icon: Icons.bar_chart,
            label: 'Visual Dashboard',
            color: Colors.cyan,
            routeName: '/visual-dashboard',
          ),
          DashboardCard(
            icon: Icons.insert_drive_file,
            label: 'Reports',
            color: Colors.brown,
            routeName: '/reports',
          ),
          DashboardCard(
            icon: Icons.notifications,
            label: 'Notifications',
            color: Colors.indigo,
            routeName: '/notifications',
          ),
        ],
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String routeName;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
      child: Card(
        elevation: 6,
        shadowColor: color.withOpacity(0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: color.withOpacity(0.1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
