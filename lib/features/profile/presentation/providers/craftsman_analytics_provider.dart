import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/di/craftsman_analytics_dependency_providers.dart';
import 'package:harafi/features/profile/domain/entities/analytics_time_filter.dart';
import 'package:harafi/features/profile/domain/entities/craftsman_analytics_entity.dart';

import 'craftsman_profile_provider.dart';

part 'craftsman_analytics_provider.g.dart';

@riverpod
class CraftsmanAnalyticsFilter extends _$CraftsmanAnalyticsFilter {
  @override
  AnalyticsTimeFilter build() {
    return AnalyticsTimeFilter.currentMonth;
  }

  void changeFilter(AnalyticsTimeFilter filter) {
    if (state == filter) return;
    state = filter;
  }
}

@riverpod
Future<CraftsmanAnalyticsEntity> craftsmanAnalytics(
  Ref ref,
  AnalyticsTimeFilter filter,
) async {
  final profile = await ref.watch(craftsmanProfileProvider.future);
  if (profile == null) {
    return CraftsmanAnalyticsEntity.empty();
  }

  final useCase = ref.watch(getCraftsmanAnalyticsUseCaseProvider);
  final result = await useCase(craftsmanId: profile.id, filter: filter);

  return result.fold(
    (failure) => throw Exception(failure.message),
    (analytics) => analytics,
  );
}
