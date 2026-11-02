import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/order_entity.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../../core/enums/user_role_enums.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrders(
    String userId,
    UserRole role,
  );
  Future<Either<Failure, OrderEntity>> createOrder(OrderEntity order);
  Future<Either<Failure, OrderEntity>> updateOrderStatus(
    String orderId,
    OrderStatus status, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  });
}
