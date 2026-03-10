import 'dart:convert';

/// Local Storage Service (Mock)
/// Simulates local database for offline-first data storage
/// 
/// HACKATHON NOTE: In production, use packages like:
/// - sqflite for SQLite database
/// - shared_preferences for simple key-value storage
/// - hive for NoSQL local storage
/// 
/// This mock implementation uses in-memory storage for demonstration.
class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  // Mock storage - in production, this would be persistent
  final Map<String, String> _storage = {};
  final List<Map<String, dynamic>> _syncQueue = [];

  /// Store data locally (offline-first)
  Future<void> saveData(String key, Map<String, dynamic> data) async {
    _storage[key] = jsonEncode(data);
    
    // Add to sync queue if not already synced
    if (!_syncQueue.any((item) => item['key'] == key)) {
      _syncQueue.add({
        'key': key,
        'data': data,
        'timestamp': DateTime.now().toIso8601String(),
      });
    }
  }

  /// Retrieve data from local storage
  Future<Map<String, dynamic>?> getData(String key) async {
    final value = _storage[key];
    if (value == null) return null;
    
    try {
      return jsonDecode(value) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Get all stored data keys
  Future<List<String>> getAllKeys() async {
    return _storage.keys.toList();
  }

  /// Save symptom entry offline
  Future<void> saveSymptomEntry({
    required String patientId,
    required List<String> symptoms,
    required String severity,
    required DateTime timestamp,
  }) async {
    final key = 'symptom_${patientId}_${timestamp.millisecondsSinceEpoch}';
    await saveData(key, {
      'type': 'symptom',
      'patientId': patientId,
      'symptoms': symptoms,
      'severity': severity,
      'timestamp': timestamp.toIso8601String(),
    });
  }

  /// Save vitals entry offline
  Future<void> saveVitalsEntry({
    required String patientId,
    required Map<String, dynamic> vitals,
    required DateTime timestamp,
  }) async {
    final key = 'vitals_${patientId}_${timestamp.millisecondsSinceEpoch}';
    await saveData(key, {
      'type': 'vitals',
      'patientId': patientId,
      'vitals': vitals,
      'timestamp': timestamp.toIso8601String(),
    });
  }

  /// Save patient registration offline (ASHA)
  Future<void> savePatientRegistration({
    required Map<String, dynamic> patientData,
    required DateTime timestamp,
  }) async {
    final key = 'registration_${patientData['phone']}_${timestamp.millisecondsSinceEpoch}';
    await saveData(key, {
      'type': 'registration',
      'patientData': patientData,
      'timestamp': timestamp.toIso8601String(),
    });
  }

  /// Save emergency alert (LoRa)
  Future<void> saveEmergencyAlert({
    required String patientId,
    required String severity,
    required List<String> symptoms,
    required DateTime timestamp,
  }) async {
    final key = 'emergency_${patientId}_${timestamp.millisecondsSinceEpoch}';
    await saveData(key, {
      'type': 'emergency',
      'patientId': patientId,
      'severity': severity,
      'symptoms': symptoms,
      'timestamp': timestamp.toIso8601String(),
      'sentViaLoRa': true,
    });
  }

  /// Get sync queue (pending data to be synced)
  List<Map<String, dynamic>> getSyncQueue() {
    return List.from(_syncQueue);
  }

  /// Clear sync queue after successful sync
  void clearSyncQueue() {
    _syncQueue.clear();
  }

  /// Get count of pending sync items
  int getPendingSyncCount() {
    return _syncQueue.length;
  }

  /// Get all symptom entries for a patient
  Future<List<Map<String, dynamic>>> getSymptomEntries(String patientId) async {
    final allKeys = await getAllKeys();
    final entries = <Map<String, dynamic>>[];

    for (final key in allKeys) {
      if (key.startsWith('symptom_$patientId')) {
        final data = await getData(key);
        if (data != null) {
          entries.add(data);
        }
      }
    }

    return entries;
  }

  /// Get all vitals entries for a patient
  Future<List<Map<String, dynamic>>> getVitalsEntries(String patientId) async {
    final allKeys = await getAllKeys();
    final entries = <Map<String, dynamic>>[];

    for (final key in allKeys) {
      if (key.startsWith('vitals_$patientId')) {
        final data = await getData(key);
        if (data != null) {
          entries.add(data);
        }
      }
    }

    return entries;
  }
}
