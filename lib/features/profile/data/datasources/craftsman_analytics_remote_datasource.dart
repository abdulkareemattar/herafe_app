import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:harafi/core/errors/exceptions.dart';

import '../../domain/entities/analytics_time_filter.dart';
import '../models/craftsman_analytics_model.dart';

abstract class CraftsmanAnalyticsRemoteDataSource {
  Future<CraftsmanAnalyticsModel> getCraftsmanAnalytics({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  });
}

class CraftsmanAnalyticsRemoteDataSourceImpl
    implements CraftsmanAnalyticsRemoteDataSource {
  static const String _rpcName = 'get_craftsman_analytics';

  final SupabaseClient supabaseClient;

  CraftsmanAnalyticsRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<CraftsmanAnalyticsModel> getCraftsmanAnalytics({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  }) async {
    try {
      final payload = await _callAnalyticsRpc(
        craftsmanId: craftsmanId,
        filter: filter,
      );

      return CraftsmanAnalyticsModel.fromRpc(payload);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<dynamic> _callAnalyticsRpc({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  }) async {
    try {
      return await supabaseClient.rpc(
        _rpcName,
        params: {'p_craftsman_id': craftsmanId, 'p_period': filter.dbValue},
      );
    } on PostgrestException catch (e) {
      if (_canFallbackWithoutPeriod(e)) {
        return supabaseClient.rpc(
          _rpcName,
          params: {'p_craftsman_id': craftsmanId},
        );
      }
      rethrow;
    }
  }

  bool _canFallbackWithoutPeriod(PostgrestException error) {
    final message = error.message.toLowerCase();

    return message.contains('p_period') ||
        message.contains('does not exist') ||
        message.contains(_rpcName);
  }
}
