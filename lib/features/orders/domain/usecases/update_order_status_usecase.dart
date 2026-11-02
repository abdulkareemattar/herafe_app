import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/enums/status_enums.dart';
import '../entities/order_entity.dart';
import '../repositories/orders_repository.dart';

class UpdateOrderStatusUseCase {
  final OrdersRepository repository;

  UpdateOrderStatusUseCase(this.repository);

  Future<Either<Failure, OrderEntity>> call(
    String orderId,
    OrderStatus status, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) {
    return repository.updateOrderStatus(
      orderId,
      status,
      quotedPrice: quotedPrice,
      finalPrice: finalPrice,
      craftsmanNotes: craftsmanNotes,
      completionDate: completionDate,
    );
  }
}
