import 'package:dartz/dartz.dart';
import 'package:harafi/core/errors/exceptions.dart';
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/features/reviews/data/datasources/reviews_remote_datasource.dart';
import 'package:harafi/features/reviews/data/models/review_model.dart';
import 'package:harafi/features/reviews/domain/entities/review_entity.dart';
import 'package:harafi/features/reviews/domain/repositories/reviews_repository.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
	final ReviewsRemoteDataSource remoteDataSource;

	ReviewsRepositoryImpl({required this.remoteDataSource});

	@override
	Future<Either<Failure, void>> addReview(ReviewEntity review) async {
		try {
			final model = ReviewModel(
				id: review.id,
				craftsmanId: review.craftsmanId,
				customerId: review.customerId,
				rating: review.rating,
				comment: review.comment,
				createdAt: review.createdAt,
			);

			await remoteDataSource.addReview(model);
			return const Right(null);
		} on ServerException catch (e) {
			return Left(ServerFailure(e.message));
		} catch (_) {
			return const Left(ServerFailure('حدث خطأ أثناء إرسال التقييم'));
		}
	}
}
