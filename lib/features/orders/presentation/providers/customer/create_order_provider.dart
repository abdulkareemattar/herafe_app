import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/core/di/orders_dependency_providers.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/core/enums/status_enums.dart';

part 'create_order_provider.g.dart';

@riverpod
class CreateOrder extends _$CreateOrder {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<void> submitOrder({
    required String craftsmanId,
    required String title,
    required String description,
    required dynamic serviceType,
    String? notes,
  }) async {
    state = const AsyncValue.loading();

    final authState = ref.read(authProvider);
    final customerId = authState.maybeWhen(
      authenticated: (u, _) => u.id,
      orElse: () => null,
    );

    if (customerId == null) {
      state = AsyncValue.error('غير مسجل دخول', StackTrace.current);
      return;
    }

    final order = OrderEntity(
      id: const Uuid().v4(),
      customerId: customerId,
      craftsmanId: craftsmanId,
      title: title,
      description: description,
      customerNotes: notes,
      status: OrderStatus.pending,
      serviceType: serviceType,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final useCase = ref.read(createOrderUseCaseProvider);
    final result = await useCase(order);

    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
}
