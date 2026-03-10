import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

/// Uploads offline sync queue to backend so doctor dashboard shows patient data.
class SyncApiService {
  static final SyncApiService _instance = SyncApiService._internal();
  factory SyncApiService() => _instance;
  SyncApiService._internal();

  String get _baseUrl => kApiBaseUrl;

  /// POST /api/sync/upload-offline with items from local queue.
  /// Returns true if upload succeeded so caller can clear local queue.
  Future<bool> uploadOfflineItems(List<Map<String, dynamic>> items) async {
    if (items.isEmpty) return true;
    try {
      final uri = Uri.parse('$_baseUrl/api/sync/upload-offline');
      final body = jsonEncode({'items': items});
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: body,
          )
          .timeout(const Duration(seconds: 15));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return true;
      }
      return false;
    } on Exception {
      // Connection refused, timeout, or no route – backend not reachable
      return false;
    }
  }
}
