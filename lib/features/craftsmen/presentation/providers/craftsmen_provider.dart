import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/craftsman_summary_entity.dart';
import 'package:harafi/core/di/craftsmen_dependency_providers.dart';

part 'craftsmen_provider.g.dart';

@riverpod
class Craftsmen extends _$Craftsmen {
  @override
  FutureOr<List<CraftsmanSummaryEntity>> build({
    String? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) async {
    final useCase = ref.watch(getCraftsmenUseCaseProvider);
    final result = await useCase.call(
      craftId: craftId,
      city: city,
      minRating: minRating,
      onlyAvailable: onlyAvailable,
      onlyVerified: onlyVerified,
    );

    return result.fold(
      (failure) => throw Exception(failure.message),
      (craftsmen) => craftsmen,
    );
  }
}

@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  String? build() => null;

  void setCategory(String? id) {
    state = id;
  }
}
