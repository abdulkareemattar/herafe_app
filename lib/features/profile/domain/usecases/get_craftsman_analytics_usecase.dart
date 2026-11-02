import 'package:dartz/dartz.dart';

import 'package:harafi/core/errors/failures.dart';

import '../entities/analytics_time_filter.dart';
import '../entities/craftsman_analytics_entity.dart';
import '../repositories/craftsman_analytics_repository.dart';

class GetCraftsmanAnalyticsUseCase {
  final CraftsmanAnalyticsRepository repository;

  GetCraftsmanAnalyticsUseCase(this.repository);

  Future<Either<Failure, CraftsmanAnalyticsEntity>> call({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  }) {
    return repository.getCraftsmanAnalytics(
      craftsmanId: craftsmanId,
      filter: filter,
    );
  }
}
