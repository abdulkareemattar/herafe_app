import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../orders/data/datasources/orders_remote_datasource.dart';
import '../../../orders/domain/entities/order_entity.dart';
import '../../../orders/domain/repositories/orders_repository.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../../core/enums/user_role_enums.dart';

import '../models/order_model.dart';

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

  @override
  Future<Either<Failure, OrderEntity>> createOrder(OrderEntity order) async {
    try {
      final model = OrderModel(
        id: order.id,
        customerId: order.customerId,
        craftsmanId: order.craftsmanId,
        title: order.title,
        description: order.description,
        customerNotes: order.customerNotes,
        craftsmanNotes: order.craftsmanNotes,
        scheduledDate: order.scheduledDate,
        quotedPrice: order.quotedPrice,
        finalPrice: order.finalPrice,
        completionDate: order.completionDate,
        status: order.status,
        serviceType: order.serviceType,
        createdAt: order.createdAt,
        updatedAt: order.updatedAt,
      );

      final result = await remoteDataSource.createOrder(model);
      return Right(result.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ أثناء إنشاء الطلب'));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> updateOrderStatus(
    String orderId,
    OrderStatus status, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) async {
    try {
      final result = await remoteDataSource.updateOrderStatus(
        orderId,
        _statusToDbValue(status),
        quotedPrice: quotedPrice,
        finalPrice: finalPrice,
        craftsmanNotes: craftsmanNotes,
        completionDate: completionDate,
      );
      return Right(result.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ أثناء تحديث حالة الطلب'));
    }
  }

  String _statusToDbValue(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'pending';
      case OrderStatus.accepted:
        return 'accepted';
      case OrderStatus.rejected:
        return 'rejected';
      case OrderStatus.inProgress:
        return 'in_progress';
      case OrderStatus.completed:
        return 'completed';
      case OrderStatus.cancelled:
        return 'cancelled';
    }
  }
}
