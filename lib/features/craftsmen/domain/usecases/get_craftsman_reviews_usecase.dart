import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/review_entity.dart';
import '../repositories/craftsmen_repository.dart';

class GetCraftsmanReviewsUsecase {
  final CraftsmenRepository repository;

  GetCraftsmanReviewsUsecase(this.repository);

  Future<Either<Failure, List<ReviewEntity>>> call(String craftsmanId) {
    return repository.getReviews(craftsmanId);
  }
}
