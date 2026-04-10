import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/di/craftsmen_dependency_providers.dart';
import '../../domain/entities/portfolio_item_entity.dart';
import '../../domain/entities/review_entity.dart';

part 'craftsman_details_providers.g.dart';

@riverpod
class CraftsmanPortfolio extends _$CraftsmanPortfolio {
  @override
  FutureOr<List<PortfolioItemEntity>> build(String craftsmanId) async {
    final useCase = ref.watch(getCraftsmanPortfolioUsecaseProvider);
    final result = await useCase.call(craftsmanId);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (items) => items,
    );
  }
}

@riverpod
class CraftsmanReviews extends _$CraftsmanReviews {
  @override
  FutureOr<List<ReviewEntity>> build(String craftsmanId) async {
    final useCase = ref.watch(getCraftsmanReviewsUsecaseProvider);
    final result = await useCase.call(craftsmanId);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (reviews) => reviews,
    );
  }
}
