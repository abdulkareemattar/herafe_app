import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../orders/data/datasources/orders_remote_datasource.dart';
import '../../../orders/domain/entities/order_entity.dart';
import '../../../orders/domain/repositories/orders_repository.dart';
import '../../../../core/enums/user_role_enums.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders(
    String userId,
    UserRole role,
  ) async {
    try {
      final models = await remoteDataSource.getOrders(userId, role);
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }
}
