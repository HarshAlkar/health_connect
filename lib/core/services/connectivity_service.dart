import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';
import 'sync_api_service.dart';

/// Connectivity Mode Enum
/// Represents the 4 connectivity states for rural healthcare scenarios
enum ConnectivityMode {
  /// Internet connection is available
  online,
  
  /// No internet connection - app works offline
  offline,
  
  /// Bluetooth Mesh network active - local device-to-device relay
  bluetoothMesh,
  
  /// LoRa emergency mode - low-bandwidth emergency alerts only
  loraEmergency,
}

/// Global Connectivity Service
/// Manages connectivity state for offline-first rural healthcare app
/// 
/// HACKATHON NOTE: This is a SIMULATED connectivity manager.
/// Real Bluetooth Mesh and LoRa implementations would require hardware-specific libraries.
/// 
/// Usage:
/// - Listen to connectivity changes via ValueNotifier
/// - Check current mode before performing network operations
/// - Automatically switches to LoRa Emergency when RED severity detected
class ConnectivityService extends ChangeNotifier {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  ConnectivityMode _currentMode = ConnectivityMode.offline;
  DateTime? _lastSyncTime;
  bool _isSyncing = false;

  /// Current connectivity mode
  ConnectivityMode get currentMode => _currentMode;

  /// Last successful sync timestamp
  DateTime? get lastSyncTime => _lastSyncTime;

  /// Whether sync is currently in progress
  bool get isSyncing => _isSyncing;

  /// Check if online connectivity is available
  bool get isOnline => _currentMode == ConnectivityMode.online;

  /// Check if offline mode is active
  bool get isOffline => _currentMode == ConnectivityMode.offline;

  /// Check if Bluetooth Mesh is active
  bool get isBluetoothMeshActive => _currentMode == ConnectivityMode.bluetoothMesh;

  /// Check if LoRa Emergency mode is active
  bool get isLoRaEmergencyActive => _currentMode == ConnectivityMode.loraEmergency;

  /// Set connectivity mode manually (for testing/simulation)
  /// In production, this would be determined by actual network detection
  void setMode(ConnectivityMode mode) {
    if (_currentMode != mode) {
      _currentMode = mode;
      notifyListeners();
    }
  }

  /// Simulate going online
  /// In production, this would be triggered by network connectivity detection
  void simulateOnline() {
    setMode(ConnectivityMode.online);
  }

  /// Simulate going offline
  void simulateOffline() {
    // Don't switch to offline if in LoRa Emergency mode
    if (_currentMode != ConnectivityMode.loraEmergency) {
      setMode(ConnectivityMode.offline);
    }
  }

  /// Activate Bluetooth Mesh mode
  /// Used when offline but nearby devices can relay data
  void activateBluetoothMesh() {
    if (_currentMode == ConnectivityMode.offline) {
      setMode(ConnectivityMode.bluetoothMesh);
    }
  }

  /// Deactivate Bluetooth Mesh mode
  void deactivateBluetoothMesh() {
    if (_currentMode == ConnectivityMode.bluetoothMesh) {
      setMode(ConnectivityMode.offline);
    }
  }

  /// Activate LoRa Emergency Mode
  /// Triggered when AI Severity = RED
  /// Only allows emergency alerts, disables normal operations
  void activateLoRaEmergency() {
    setMode(ConnectivityMode.loraEmergency);
  }

  /// Deactivate LoRa Emergency Mode
  /// Returns to previous mode (usually offline)
  void deactivateLoRaEmergency() {
    setMode(ConnectivityMode.offline);
  }

  /// Sync queued offline data to backend so doctor dashboard shows patient data.
  /// Uploads local queue to POST /api/sync/upload-offline. Works when device has network (try even if app shows Offline).
  Future<bool> syncData() async {
    if (_isSyncing) return false;

    _isSyncing = true;
    notifyListeners();

    final storage = LocalStorageService();
    final queue = storage.getSyncQueue();
    final items = <Map<String, dynamic>>[];
    for (final item in queue) {
      final data = item['data'] as Map<String, dynamic>?;
      if (data == null) continue;
      final type = data['type'] as String?;
      if (type == 'symptom' &&
          data['patientId'] != null &&
          data['symptoms'] != null) {
        items.add({
          'type': 'symptom',
          'data': {
            'patientId': data['patientId'],
            'symptoms': data['symptoms'],
            'severity': data['severity'] ?? 'GREEN',
            'aiMessage': data['aiMessage'],
            'timestamp': data['timestamp'],
          },
        });
      }
    }

    bool ok = false;
    if (items.isNotEmpty) {
      ok = await SyncApiService().uploadOfflineItems(items);
      if (ok) {
        storage.clearSyncQueue();
        _lastSyncTime = DateTime.now();
      }
    } else {
      ok = true;
      _lastSyncTime = DateTime.now();
    }

    _isSyncing = false;
    notifyListeners();
    return ok;
  }

  /// Get connectivity status description for UI
  String getStatusDescription() {
    switch (_currentMode) {
      case ConnectivityMode.online:
        return 'Online - Full connectivity available';
      case ConnectivityMode.offline:
        return 'Offline - Data stored locally';
      case ConnectivityMode.bluetoothMesh:
        return 'Bluetooth Mesh (Simulated) - Local relay active';
      case ConnectivityMode.loraEmergency:
        return 'LoRa Emergency (Simulated) - Emergency alerts only';
    }
  }

  /// Get connectivity icon name for UI (deprecated - use getStatusIconData instead)
  String getStatusIcon() {
    switch (_currentMode) {
      case ConnectivityMode.online:
        return 'wifi';
      case ConnectivityMode.offline:
        return 'cloud_off';
      case ConnectivityMode.bluetoothMesh:
        return 'bluetooth';
      case ConnectivityMode.loraEmergency:
        return 'emergency';
    }
  }
}
