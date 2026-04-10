import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/order_entity.dart';
import '../../../../core/enums/user_role_enums.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrders(
    String userId,
    UserRole role,
  );
}
