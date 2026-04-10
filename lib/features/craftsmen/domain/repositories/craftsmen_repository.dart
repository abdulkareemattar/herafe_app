import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/craftsman_summary_entity.dart';
import '../entities/portfolio_item_entity.dart';
import '../entities/review_entity.dart';

abstract class CraftsmenRepository {
  Future<Either<Failure, List<CraftsmanSummaryEntity>>> getCraftsmen({
    String? searchQuery,
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  });

  Future<Either<Failure, List<PortfolioItemEntity>>> getPortfolioItems(
    String craftsmanId,
  );

  Future<Either<Failure, List<ReviewEntity>>> getReviews(String craftsmanId);
}
