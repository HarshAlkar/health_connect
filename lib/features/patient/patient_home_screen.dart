import 'package:flutter/material.dart';
import 'patient_main.dart';

/// Patient Home Screen
/// Redirects to Patient Main Screen with bottom navigation
class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PatientMainScreen();
  }
}
