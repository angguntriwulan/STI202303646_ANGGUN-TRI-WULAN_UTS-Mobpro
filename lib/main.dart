import 'package:flutter/material.dart';
import 'package:my_event_planner/utils/app_theme.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyEventPlannerApp());
}

class MyEventPlannerApp extends StatelessWidget {
  const MyEventPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Event Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme().lig, // ✅ pakai tema dari app_theme.dart
      home: const HomePage(),

    );
  }
}

extension on AppTheme {
  ThemeData? get lig => null;
}
