import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/craftsman_summary_entity.dart';
import '../repositories/craftsmen_repository.dart';

class GetCraftsmenUseCase {
  final CraftsmenRepository repository;

  GetCraftsmenUseCase(this.repository);

  Future<Either<Failure, List<CraftsmanSummaryEntity>>> call({
    String? searchQuery,
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) {
    return repository.getCraftsmen(
      searchQuery: searchQuery,
      craftId: craftId,
      city: city,
      minRating: minRating,
      onlyAvailable: onlyAvailable,
      onlyVerified: onlyVerified,
    );
  }
}
