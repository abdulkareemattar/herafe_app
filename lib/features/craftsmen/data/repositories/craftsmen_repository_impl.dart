import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/craftsman_summary_entity.dart';
import '../../domain/entities/portfolio_item_entity.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/craftsmen_repository.dart';
import '../datasources/craftsmen_remote_datasource.dart';

class CraftsmenRepositoryImpl implements CraftsmenRepository {
  final CraftsmenRemoteDataSource remoteDataSource;

  CraftsmenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CraftsmanSummaryEntity>>> getCraftsmen({
    String? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) async {
    try {
      final models = await remoteDataSource.getCraftsmen(
        craftId: craftId,
        city: city,
        minRating: minRating,
        onlyAvailable: onlyAvailable,
        onlyVerified: onlyVerified,
      );
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ï؟½'));
    }
  }

  @override
  Future<Either<Failure, List<PortfolioItemEntity>>> getPortfolioItems(
    String craftsmanId,
  ) async {
    try {
      final models = await remoteDataSource.getPortfolioItems(craftsmanId);
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½'));
    }
  }

  @override
  Future<Either<Failure, List<ReviewEntity>>> getReviews(
    String craftsmanId,
  ) async {
    try {
      final models = await remoteDataSource.getReviews(craftsmanId);
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½ï؟½'));
    }
  }
}
