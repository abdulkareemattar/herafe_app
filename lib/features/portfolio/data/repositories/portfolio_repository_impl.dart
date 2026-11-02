import 'dart:io';

import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/portfolio_item_entity.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_remote_datasource.dart';

 class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioRemoteDataSource remoteDataSource;

  PortfolioRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<PortfolioItemEntity>>> getPortfolioItems({
    required String craftsmanId,
  }) async {
    try {
      final models = await remoteDataSource.getPortfolioItems(
        craftsmanId: craftsmanId,
      );
      return Right(models.map((item) => item.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, PortfolioItemEntity>> addPortfolioItem({
    required String craftsmanId,
    required File imageFile,
    String? description,
  }) async {
    try {
      final model = await remoteDataSource.addPortfolioItem(
        craftsmanId: craftsmanId,
        imageFile: imageFile,
        description: description,
      );
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> deletePortfolioItem({
    required String craftsmanId,
    required String portfolioItemId,
  }) async {
    try {
      await remoteDataSource.deletePortfolioItem(
        craftsmanId: craftsmanId,
        portfolioItemId: portfolioItemId,
      );
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred: $e'));
    }
  }
}
