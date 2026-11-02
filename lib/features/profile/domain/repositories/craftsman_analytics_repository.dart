import 'package:dartz/dartz.dart';

import 'package:harafi/core/errors/failures.dart';

import '../entities/analytics_time_filter.dart';
import '../entities/craftsman_analytics_entity.dart';

abstract class CraftsmanAnalyticsRepository {
  Future<Either<Failure, CraftsmanAnalyticsEntity>> getCraftsmanAnalytics({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  });
}
