import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/reviews/domain/entities/review_entity.dart';
import 'package:harafi/features/reviews/domain/repositories/reviews_repository.dart';

class AddReviewUseCase {
	final ReviewsRepository repository;

	AddReviewUseCase(this.repository);

	Future<Either<Failure, void>> call(ReviewEntity review) {
		return repository.addReview(review);
	}
}
