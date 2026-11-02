import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class SupabaseLoggerClient extends http.BaseClient {
  final http.Client _inner = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (kDebugMode) {
      debugPrint('[SUPABASE REQUEST] ${request.method} ${request.url}');
    }

    final startTime = DateTime.now();
    try {
      final response = await _inner.send(request);
      final responseTime = DateTime.now().difference(startTime).inMilliseconds;

      if (kDebugMode) {
        debugPrint(
          '[SUPABASE RESPONSE] ${response.statusCode} (${responseTime}ms) ${request.method} ${request.url}',
        );
      }

      // Do not consume the response stream for logging. Buffering large
      // payloads here can block the UI isolate and trigger Android ANR.
      return response;
    } catch (e) {
      if (kDebugMode) {
        debugPrint(
          '[SUPABASE ERROR] ${request.method} ${request.url} -> $e',
        );
      }
      rethrow;
    }
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}
