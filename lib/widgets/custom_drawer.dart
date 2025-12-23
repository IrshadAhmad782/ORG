import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          drawerItem(context, 'Dashboard', '/'),
          drawerItem(context, 'Employee System', '/employee'),
          drawerItem(context, 'Finance Management', '/finance'),
          drawerItem(context, 'Event Budgeting', '/event-budgeting'),
          drawerItem(context, 'Stock Distribution', '/stock'),
          drawerItem(context, 'Assisted Students', '/students'),
          drawerItem(context, 'Upcoming Events', '/upcoming-events'),
          drawerItem(context, 'Reports & Export', '/reports'),
          drawerItem(context, 'Notifications', '/notifications'),
        ],
      ),
    );
  }

  ListTile drawerItem(BuildContext context, String title, String route) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pushNamed(context, route);
      },
    );
  }
}
