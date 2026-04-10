import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/craft_entity.dart';
import '../../domain/repositories/craft_repository.dart';
import '../datasources/craft_remote_datasource.dart';

class CraftRepositoryImpl implements CraftRepository {
  final CraftRemoteDataSource remoteDataSource;

  CraftRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CraftEntity>>> getActiveCrafts() async {
    try {
      final models = await remoteDataSource.getActiveCrafts();
      final entities = models.map((e) => e.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: $e'));
    }
  }
}
