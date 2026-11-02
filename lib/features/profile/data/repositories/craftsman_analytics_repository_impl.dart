import 'package:dartz/dartz.dart';

import 'package:harafi/core/errors/exceptions.dart';
import 'package:harafi/core/errors/failures.dart';

import '../../domain/entities/analytics_time_filter.dart';
import '../../domain/entities/craftsman_analytics_entity.dart';
import '../../domain/repositories/craftsman_analytics_repository.dart';
import '../datasources/craftsman_analytics_remote_datasource.dart';

class CraftsmanAnalyticsRepositoryImpl implements CraftsmanAnalyticsRepository {
  final CraftsmanAnalyticsRemoteDataSource remoteDataSource;

  CraftsmanAnalyticsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, CraftsmanAnalyticsEntity>> getCraftsmanAnalytics({
    required String craftsmanId,
    required AnalyticsTimeFilter filter,
  }) async {
    try {
      final model = await remoteDataSource.getCraftsmanAnalytics(
        craftsmanId: craftsmanId,
        filter: filter,
      );

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return const Left(ServerFailure('حدث خطأ أثناء تحميل الإحصائيات'));
    }
  }
}
