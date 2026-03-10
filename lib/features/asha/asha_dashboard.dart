import 'package:flutter/material.dart';
import '../../features/auth/role_selection_screen.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/connectivity_status_widget.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/local_storage_service.dart';
import 'patient_registration.dart';
import 'patient_records.dart';
import 'emergency_alerts.dart';

/// ASHA Worker Dashboard
/// Main dashboard showing statistics and quick access to key features
class ASHADashboard extends StatelessWidget {
  const ASHADashboard({super.key});

  // Mock data - will be replaced with actual data later
  static const int totalPatients = 142;
  static const int todayVisits = 8;
  static const int emergencyAlerts = 3;
  static const int highRiskPatients = 12;

  void _handleLogout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const RoleSelectionScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ASHA Worker Dashboard'),
        automaticallyImplyLeading: false, // Remove back button
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.medical_services,
                          size: 32,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome, ASHA Worker',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Manage patient records and health services',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Connectivity Status Card
              const ConnectivityStatusWidget(),
              const SizedBox(height: 16),

              // Bluetooth Mesh Toggle (when offline)
              ListenableBuilder(
                listenable: ConnectivityService(),
                builder: (context, _) {
                  final connectivityService = ConnectivityService();
                  if (connectivityService.isOffline) {
                    return Card(
                      color: Colors.blue.withOpacity(0.05),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.bluetooth,
                                  size: 20,
                                  color: Colors.blue[700],
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Bluetooth Mesh (Simulated)',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Enable Bluetooth Mesh to relay patient data to nearby ASHA devices when offline.',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                            const SizedBox(height: 12),
                            SwitchListTile(
                              value: connectivityService.isBluetoothMeshActive,
                              onChanged: (value) {
                                if (value) {
                                  connectivityService.activateBluetoothMesh();
                                } else {
                                  connectivityService.deactivateBluetoothMesh();
                                }
                              },
                              title: const Text('Activate Bluetooth Mesh (Simulated)'),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              const SizedBox(height: 24),

              // Statistics cards
              const Text(
                'Overview',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              // Grid of stat cards
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [
                  StatCard(
                    title: 'Total Registered Patients',
                    value: totalPatients.toString(),
                    icon: Icons.people,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const PatientRecordsScreen(),
                        ),
                      );
                    },
                  ),
                  StatCard(
                    title: "Today's Visits",
                    value: todayVisits.toString(),
                    icon: Icons.calendar_today,
                  ),
                  StatCard(
                    title: 'Emergency Alerts',
                    value: emergencyAlerts.toString(),
                    icon: Icons.warning,
                    iconColor: const Color(0xFFB85450),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const EmergencyAlertsScreen(),
                        ),
                      );
                    },
                  ),
                  StatCard(
                    title: 'High-Risk Patients',
                    value: highRiskPatients.toString(),
                    icon: Icons.priority_high,
                    iconColor: const Color(0xFF8B6F47),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const PatientRecordsScreen(
                            filterHighRisk: true,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Quick actions
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              // Register Patient button
              Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.person_add,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: const Text('Register New Patient'),
                  subtitle: const Text('Register a patient on their behalf'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const PatientRegistrationScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // View All Patients
              Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.list,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: const Text('View All Patients'),
                  subtitle: const Text('Browse and manage patient records'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const PatientRecordsScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // Emergency Alerts (LoRa)
              ListenableBuilder(
                listenable: ConnectivityService(),
                builder: (context, _) {
                  final connectivityService = ConnectivityService();
                  return Card(
                    color: connectivityService.isLoRaEmergencyActive
                        ? Colors.red.withOpacity(0.1)
                        : null,
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB85450).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.warning,
                          color: Color(0xFFB85450),
                        ),
                      ),
                      title: const Text('Emergency Alerts'),
                      subtitle: Text(
                        connectivityService.isLoRaEmergencyActive
                            ? 'LoRa Emergency (Simulated) Active - Emergency alerts only'
                            : 'View urgent cases requiring attention',
                      ),
                      trailing: connectivityService.isLoRaEmergencyActive
                          ? const Icon(Icons.emergency, color: Colors.red)
                          : const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const EmergencyAlertsScreen(),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Sync Status and Queue
              ListenableBuilder(
                listenable: ConnectivityService(),
                builder: (context, _) {
                  final connectivityService = ConnectivityService();
                  final storageService = LocalStorageService();
                  final pendingCount = storageService.getPendingSyncCount();

                  return Card(
                    color: connectivityService.isOnline
                        ? Colors.green.withOpacity(0.05)
                        : Colors.grey[100],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                connectivityService.isOnline
                                    ? Icons.cloud_done
                                    : Icons.cloud_off,
                                color: connectivityService.isOnline
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      connectivityService.isOnline
                                          ? 'Online - Synced'
                                          : 'Offline Mode',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      connectivityService.isOnline
                                          ? 'All data synced to server'
                                          : 'Data stored locally. Will sync when online.',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    if (pendingCount > 0) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        '$pendingCount items pending sync',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.orange[700],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              if (connectivityService.isSyncing)
                                const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              else if (connectivityService.isOnline ||
                                  connectivityService.isBluetoothMeshActive)
                                TextButton(
                                  onPressed: () async {
                                    final success = await connectivityService.syncData();
                                    if (success && context.mounted) {
                                      storageService.clearSyncQueue();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Sync completed successfully'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    } else if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Sync failed. Check connectivity.'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  child: const Text('Sync Now'),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
