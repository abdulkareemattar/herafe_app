import 'package:harafi/core/enums/status_enums.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/core/di/orders_dependency_providers.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';

part 'orders_provider.g.dart';

@riverpod
class Orders extends _$Orders {
  @override
  FutureOr<List<OrderEntity>> build() async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, profileCompleted) => u,
      orElse: () => null,
    );

    if (user == null) return [];

    final useCase = ref.watch(getOrdersUseCaseProvider);
    final result = await useCase.call(user.id, user.role);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (orders) => orders,
    );
  }

  Future<void> updateOrderStatus(
    String orderId,
    OrderStatus newStatus, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) async {
    final useCase = ref.read(updateOrderStatusUseCaseProvider);
    final result = await useCase.call(
      orderId,
      newStatus,
      quotedPrice: quotedPrice,
      finalPrice: finalPrice,
      craftsmanNotes: craftsmanNotes,
      completionDate: completionDate,
    );

    result.fold(
      (failure) {
        // You might want to handle error like showing a snackbar,
        // but Riverpod async mutations require try/catch usually if returned.
        throw Exception(failure.message);
      },
      (updatedOrder) {
        // Optimistically update the list
        final currentOrders = state.value ?? [];
        state = AsyncData(
          currentOrders.map((o) => o.id == orderId ? updatedOrder : o).toList(),
        );
      },
    );
  }
}
