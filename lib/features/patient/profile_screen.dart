import 'package:flutter/material.dart';
import '../../features/auth/role_selection_screen.dart';
import '../../widgets/connectivity_status_widget.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/local_storage_service.dart';

/// Profile Screen
/// Personal info, family management, language, voice assist, sync status, logout
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _voiceAssistEnabled = false;
  String _selectedLanguage = 'English';
  bool _isSyncing = false;

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const RoleSelectionScreen(),
                ),
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _handleSync() async {
    final connectivityService = ConnectivityService();
    final storageService = LocalStorageService();

    setState(() {
      _isSyncing = true;
    });

    // Upload offline queue to backend so doctor dashboard shows patient data
    final success = await connectivityService.syncData();

    if (mounted) {
      setState(() {
        _isSyncing = false;
      });

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Sync completed – doctor dashboard will show your data',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Sync failed. Start backend (npm start in backend/) and ensure this device can reach it. On a real phone, use your PC IP in api_config.dart.',
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        child: Icon(Icons.person, size: 32),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Patient Name',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'patient@example.com',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Edit profile functionality will be implemented',
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Personal Information
              const Text(
                'Personal Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: const Text('Name'),
                      subtitle: const Text('Patient Name'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Edit name functionality will be implemented',
                            ),
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text('Phone'),
                      subtitle: const Text('+91 98765 43210'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Edit phone functionality will be implemented',
                            ),
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.location_on),
                      title: const Text('Village'),
                      subtitle: const Text('Village Name'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Edit village functionality will be implemented',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Family Profiles
              const Text(
                'Family Profiles',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.family_restroom),
                  title: const Text('Manage Family Members'),
                  subtitle: const Text('Add or remove family members'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Manage family functionality will be implemented',
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Settings
              const Text(
                'Settings',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: const Text('Language'),
                      subtitle: Text(_selectedLanguage),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Select Language'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                RadioListTile<String>(
                                  title: const Text('English'),
                                  value: 'English',
                                  groupValue: _selectedLanguage,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLanguage = value!;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
                                RadioListTile<String>(
                                  title: const Text('Hindi'),
                                  value: 'Hindi',
                                  groupValue: _selectedLanguage,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLanguage = value!;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
                                RadioListTile<String>(
                                  title: const Text('Marathi'),
                                  value: 'Marathi',
                                  groupValue: _selectedLanguage,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLanguage = value!;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
                                RadioListTile<String>(
                                  title: const Text('Punjabi'),
                                  value: 'Punjabi',
                                  groupValue: _selectedLanguage,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLanguage = value!;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      secondary: const Icon(Icons.record_voice_over),
                      title: const Text('Voice Assist'),
                      subtitle: const Text(
                        'Enable voice assistance for navigation',
                      ),
                      value: _voiceAssistEnabled,
                      onChanged: (value) {
                        setState(() {
                          _voiceAssistEnabled = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Connectivity Status
              const Text(
                'Connectivity Status',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const ConnectivityStatusWidget(showLastSync: true),
              const SizedBox(height: 12),

              // Connectivity Explanation
              Card(
                child: ExpansionTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Connectivity Modes Explained'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildModeExplanation(
                            icon: Icons.wifi,
                            title: 'Online',
                            description:
                                'Full internet connectivity. All features available. Data syncs automatically.',
                            color: Colors.green,
                          ),
                          const SizedBox(height: 12),
                          _buildModeExplanation(
                            icon: Icons.cloud_off,
                            title: 'Offline',
                            description:
                                'No internet connection. App works offline. Data stored locally and synced when online.',
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          _buildModeExplanation(
                            icon: Icons.bluetooth,
                            title: 'Bluetooth Mesh (Simulated)',
                            description:
                                'Local device-to-device relay network (simulated). Allows data sharing between nearby devices when offline.',
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 12),
                          _buildModeExplanation(
                            icon: Icons.emergency,
                            title: 'LoRa Emergency (Simulated)',
                            description:
                                'Low-bandwidth emergency mode (simulated). Activated for RED severity cases. Sends emergency alerts only.',
                            color: Colors.red,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Data & Sync
              const Text(
                'Data & Sync',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              ListenableBuilder(
                listenable: ConnectivityService(),
                builder: (context, _) {
                  final connectivityService = ConnectivityService();
                  final storageService = LocalStorageService();
                  final pendingCount = storageService.getPendingSyncCount();

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                connectivityService.isOnline
                                    ? Icons.cloud_done
                                    : Icons.cloud_off,
                                color: connectivityService.isOnline
                                    ? Colors.green
                                    : Colors.grey[600],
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
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      connectivityService.isOnline
                                          ? 'All data synced to server'
                                          : 'Data stored locally. Sync when online.',
                                      style: const TextStyle(
                                        fontSize: 14,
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
                              if (_isSyncing)
                                const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              else if (connectivityService.isOnline ||
                                  connectivityService.isBluetoothMeshActive)
                                TextButton(
                                  onPressed: _handleSync,
                                  child: const Text('Sync Now'),
                                ),
                            ],
                          ),
                          if (!connectivityService.isOnline &&
                              !connectivityService.isBluetoothMeshActive) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    size: 16,
                                    color: Colors.orange[700],
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Connect to internet or enable Bluetooth Mesh (Simulated) to sync data.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.orange[900],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // Logout
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _handleLogout(context),
                  icon: const Icon(Icons.logout),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text('Logout', style: TextStyle(fontSize: 16)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeExplanation({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _darkenColor(color),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 12, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Helper to darken a color (simulates shade900 for any Color)
  Color _darkenColor(Color color) {
    return Color.fromRGBO(
      (color.red * 0.4).round().clamp(0, 255),
      (color.green * 0.4).round().clamp(0, 255),
      (color.blue * 0.4).round().clamp(0, 255),
      1.0,
    );
  }
}
