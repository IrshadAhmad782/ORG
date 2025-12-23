import 'package:flutter/material.dart';

// Import each file only once
import '../modules/dashboard/dashboard_screen.dart';
import '../modules/employee_system/employee_screen.dart';
import '../modules/employee_system/login_screen.dart';
import '../modules/employee_system/employee_home.dart';
import '../modules/finance_management/finance_screen.dart';
import '../modules/event_budgeting/event_budgeting_screen.dart';
import '../modules/event_budgeting/event_budget_screen.dart';
import '../modules/stock_distribution/stock_distribution_screen.dart';
import '../modules/assisted_students/assisted_students_screen.dart';
import '../modules/upcoming_events/upcoming_events_screen.dart';
import '../modules/visual_dashboard/visual_dashboard_screen.dart';
import '../modules/reports_export/reports_screen.dart';
import '../modules/notifications/notifications_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const DashboardScreen(),
  '/employee': (context) => const EmployeeScreen(),
  '/employee-login': (context) => const LoginScreen(),
  '/employee-home': (context) => const EmployeeHome(),

  '/finance': (context) => const FinanceScreen(),
  '/event-budgeting': (context) => const EventBudgetingScreen(),
  '/event-budget': (context) => const EventBudgetScreen(),

  '/stock': (context) => const StockDistributionScreen(),

  '/students': (context) => const AssistedStudentsScreen(),

  '/upcoming-events': (context) => const UpcomingEventsScreen(),

  '/visual-dashboard': (context) => const VisualDashboardScreen(),

  '/reports': (context) => const ReportsScreen(),

  '/notifications': (context) => const NotificationsScreen(),
};
