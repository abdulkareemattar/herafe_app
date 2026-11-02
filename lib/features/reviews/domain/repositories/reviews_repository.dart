import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/reviews/domain/entities/review_entity.dart';

abstract class ReviewsRepository {
	Future<Either<Failure, void>> addReview(ReviewEntity review);
}
