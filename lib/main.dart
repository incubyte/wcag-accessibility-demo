import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/screens/dashboard_screen.dart';
import 'package:wcag_accessibility_demo/theme/app_theme.dart';

void main() {
  runApp(const WcagDemoApp());
}

class WcagDemoApp extends StatelessWidget {
  const WcagDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WCAG 2.2 Accessibility Demo',
      theme: appTheme,
      home: const DashboardScreen(),
    );
  }
}
