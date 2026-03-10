import 'package:flutter/material.dart';

/// Severity badge widget for displaying AI severity results
/// Green (Normal), Yellow (Monitor), Red (Emergency)
enum SeverityLevel { green, yellow, red }

class SeverityBadge extends StatelessWidget {
  final SeverityLevel severity;
  final String label;

  const SeverityBadge({
    super.key,
    required this.severity,
    required this.label,
  });

  Color get _color {
    switch (severity) {
      case SeverityLevel.green:
        return const Color(0xFF5F7D7E); // Muted green
      case SeverityLevel.yellow:
        return const Color(0xFF8B6F47); // Muted yellow/brown
      case SeverityLevel.red:
        return const Color(0xFFB85450); // Muted red
    }
  }

  String get _text {
    switch (severity) {
      case SeverityLevel.green:
        return 'Normal';
      case SeverityLevel.yellow:
        return 'Monitor';
      case SeverityLevel.red:
        return 'Emergency';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _color, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: _color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            _text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _color,
            ),
          ),
        ],
      ),
    );
  }
}
