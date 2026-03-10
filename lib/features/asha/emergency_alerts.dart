import 'package:flutter/material.dart';
import '../../widgets/severity_badge.dart';
import '../../widgets/connectivity_status_widget.dart';
import '../../core/services/connectivity_service.dart';

/// Emergency Alerts Screen
/// Shows RED severity cases requiring immediate attention
class EmergencyAlertsScreen extends StatelessWidget {
  const EmergencyAlertsScreen({super.key});

  // Mock emergency data
  static final List<Map<String, dynamic>> _emergencies = [
    {
      'name': 'Ramesh Kumar',
      'age': 45,
      'village': 'Village A',
      'severity': 'RED',
      'symptoms': 'High fever, difficulty breathing',
      'time': '2 hours ago',
      'contact': '+91 98765 43210',
    },
    {
      'name': 'Sunita Devi',
      'age': 55,
      'village': 'Village C',
      'severity': 'RED',
      'symptoms': 'Chest pain, dizziness',
      'time': '4 hours ago',
      'contact': '+91 98765 43211',
    },
    {
      'name': 'Rajesh Patel',
      'age': 38,
      'village': 'Village B',
      'severity': 'RED',
      'symptoms': 'Severe headache, vomiting',
      'time': '6 hours ago',
      'contact': '+91 98765 43212',
    },
  ];

  void _handleCall(BuildContext context, String contact) {
    // Placeholder for call functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling $contact...'),
      ),
    );
  }

  void _viewPatientDetails(BuildContext context, Map<String, dynamic> emergency) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(emergency['name']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Age: ${emergency['age']}'),
            Text('Village: ${emergency['village']}'),
            Text('Symptoms: ${emergency['symptoms']}'),
            Text('Reported: ${emergency['time']}'),
            const SizedBox(height: 8),
            const SeverityBadge(
              severity: SeverityLevel.red,
              label: 'Emergency',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _handleCall(context, emergency['contact']);
            },
            child: const Text('Call Patient'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Alerts'),
      ),
      // LoRa Emergency Mode Banner
      persistentFooterButtons: [
        ListenableBuilder(
          listenable: ConnectivityService(),
          builder: (context, _) {
            final connectivityService = ConnectivityService();
            if (connectivityService.isLoRaEmergencyActive) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: Colors.red.withOpacity(0.2),
                child: Row(
                  children: [
                    const Icon(Icons.emergency, color: Colors.red, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'LoRa Emergency Mode Active (Simulated)',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          Text(
                            'Emergency alerts sent via LoRa network (Simulated)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red[900],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
      body: Column(
        children: [
          // Connectivity Status
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: const ConnectivityStatusWidget(compact: false),
          ),
          Expanded(
            child: _emergencies.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: Colors.green,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No Emergency Alerts',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text('All patients are stable'),
                      ],
                    ),
                  )
          : ListView.builder(
              itemCount: _emergencies.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final emergency = _emergencies[index];
                return Card(
                  color: const Color(0xFFB85450).withOpacity(0.1),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: () => _viewPatientDetails(context, emergency),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      emergency['name'],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${emergency['age']} years • ${emergency['village']}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SeverityBadge(
                                severity: SeverityLevel.red,
                                label: 'Emergency',
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.warning,
                                      size: 16,
                                      color: Color(0xFFB85450),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'Symptoms:',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(emergency['symptoms']),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                emergency['time'],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.phone),
                                color: Theme.of(context).colorScheme.primary,
                                onPressed: () => _handleCall(context, emergency['contact']),
                                tooltip: 'Call Patient',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
