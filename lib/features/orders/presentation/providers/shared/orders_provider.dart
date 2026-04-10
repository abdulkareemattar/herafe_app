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
    final user = authState.whenOrNull(
      authenticated: (u, profileCompleted) => u,
    );

    if (user == null) return [];

    final useCase = ref.watch(getOrdersUseCaseProvider);
    final result = await useCase.call(user.id, user.role);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (orders) => orders,
    );
  }
}

