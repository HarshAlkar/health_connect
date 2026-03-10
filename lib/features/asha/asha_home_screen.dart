import 'package:flutter/material.dart';
import 'asha_dashboard.dart';

/// ASHA Worker Home Screen
/// Redirects to ASHA Dashboard
class ASHAHomeScreen extends StatelessWidget {
  const ASHAHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ASHADashboard();
  }
}
