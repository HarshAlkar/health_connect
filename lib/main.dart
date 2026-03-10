import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/role_selection_screen.dart';

/// HealthConnect - Rural Healthcare Mobile Application
/// Main entry point of the application
void main() {
  runApp(const HealthConnectApp());
}

class HealthConnectApp extends StatelessWidget {
  const HealthConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthConnect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const RoleSelectionScreen(),
    );
  }
}
