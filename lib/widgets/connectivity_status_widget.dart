import 'package:flutter/material.dart';
import '../core/services/connectivity_service.dart';

/// Connectivity Status Widget
/// Displays current connectivity mode with icon and text
/// Accessible design - uses both icon and text (not color-only)
/// 
/// Shows:
/// - Current connectivity mode
/// - Status description
/// - Last sync time (if available)
class ConnectivityStatusWidget extends StatelessWidget {
  final bool showLastSync;
  final bool compact;

  const ConnectivityStatusWidget({
    super.key,
    this.showLastSync = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final connectivityService = ConnectivityService();

    return ListenableBuilder(
      listenable: connectivityService,
      builder: (context, _) {
        final mode = connectivityService.currentMode;
        final iconName = connectivityService.getStatusIcon();
        final description = connectivityService.getStatusDescription();
        final lastSync = connectivityService.lastSyncTime;

        // Get icon based on mode
        IconData icon;
        Color iconColor;
        String statusText;

        switch (mode) {
          case ConnectivityMode.online:
            icon = Icons.wifi;
            iconColor = Colors.green;
            statusText = 'Online';
            break;
          case ConnectivityMode.offline:
            icon = Icons.cloud_off;
            iconColor = Colors.grey;
            statusText = 'Offline';
            break;
          case ConnectivityMode.bluetoothMesh:
            icon = Icons.bluetooth;
            iconColor = Colors.blue;
            statusText = 'Bluetooth Mesh (Simulated)';
            break;
          case ConnectivityMode.loraEmergency:
            icon = Icons.emergency;
            iconColor = Colors.red;
            statusText = 'LoRa Emergency (Simulated)';
            break;
        }

        if (compact) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 4),
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 12,
                  color: iconColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        }

        return Card(
          color: _getCardColor(mode),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _getTextColor(mode),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 12,
                          color: _getTextColor(mode).withOpacity(0.7),
                        ),
                      ),
                      if (showLastSync && lastSync != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Last sync: ${_formatTime(lastSync)}',
                          style: TextStyle(
                            fontSize: 11,
                            color: _getTextColor(mode).withOpacity(0.6),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getCardColor(ConnectivityMode mode) {
    switch (mode) {
      case ConnectivityMode.online:
        return Colors.green.withOpacity(0.1);
      case ConnectivityMode.offline:
        return Colors.grey.withOpacity(0.1);
      case ConnectivityMode.bluetoothMesh:
        return Colors.blue.withOpacity(0.1);
      case ConnectivityMode.loraEmergency:
        return Colors.red.withOpacity(0.1);
    }
  }

  Color _getTextColor(ConnectivityMode mode) {
    switch (mode) {
      case ConnectivityMode.online:
        return Colors.green.shade900;
      case ConnectivityMode.offline:
        return Colors.grey.shade800;
      case ConnectivityMode.bluetoothMesh:
        return Colors.blue.shade900;
      case ConnectivityMode.loraEmergency:
        return Colors.red.shade900;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
