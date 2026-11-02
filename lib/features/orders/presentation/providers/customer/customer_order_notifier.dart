import 'package:harafi/core/di/orders_dependency_providers.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'customer_order_state.dart';

part 'customer_order_notifier.g.dart';

final customerOrderNotifierProvider = customerOrderProvider;

@riverpod
class CustomerOrderNotifier extends _$CustomerOrderNotifier {
  @override
  FutureOr<CustomerOrderState> build() async {
    return _loadOrders();
  }

  Future<void> refreshOrders() async {
    final filter =
        state.asData?.value.maybeMap(
          loaded: (value) => value.filter,
          orElse: () => CustomerOrderFilter.all,
        ) ??
        CustomerOrderFilter.all;

    state = const AsyncLoading();
    state = AsyncData(await _loadOrders(filter: filter));
  }

  void setFilter(CustomerOrderFilter filter) {
    final current = state.asData?.value;
    if (current == null) return;

    current.maybeMap(
      loaded: (loaded) {
        state = AsyncData(loaded.copyWith(filter: filter));
      },
      orElse: () {},
    );
  }

  Future<void> cancelOrder(String orderId) async {
    await _updateOrder(orderId, status: OrderStatus.cancelled);
  }

  Future<void> approveQuotedOrder(String orderId) async {
    await _updateOrder(orderId, status: OrderStatus.inProgress);
  }

  Future<void> _updateOrder(
    String orderId, {
    required OrderStatus status,
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;

    final loadedState = current.maybeMap(
      loaded: (value) => value,
      orElse: () => null,
    );

    if (loadedState == null) return;

    state = AsyncData(loadedState.copyWith(isUpdating: true));

    final updateOrderStatus = ref.read(updateOrderStatusUseCaseProvider);
    final result = await updateOrderStatus.call(
      orderId,
      status,
      quotedPrice: quotedPrice,
      finalPrice: finalPrice,
      craftsmanNotes: craftsmanNotes,
      completionDate: completionDate,
    );

    result.fold(
      (failure) {
        state = AsyncData(CustomerOrderState.error(message: failure.message));
      },
      (updatedOrder) {
        final updatedOrders = loadedState.orders
            .map((order) => order.id == orderId ? updatedOrder : order)
            .toList();

        state = AsyncData(
          CustomerOrderState.loaded(
            orders: updatedOrders,
            filter: loadedState.filter,
            isUpdating: false,
          ),
        );
      },
    );
  }

  Future<CustomerOrderState> _loadOrders({
    CustomerOrderFilter filter = CustomerOrderFilter.all,
  }) async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) {
      return const CustomerOrderState.error(message: 'يرجى تسجيل الدخول أولاً');
    }

    final getOrdersUseCase = ref.watch(getOrdersUseCaseProvider);
    final result = await getOrdersUseCase.call(user.id, UserRole.customer);

    return result.fold(
      (failure) => CustomerOrderState.error(message: failure.message),
      (orders) => CustomerOrderState.loaded(
        orders: _sortOrders(orders),
        filter: filter,
      ),
    );
  }

  List<OrderEntity> _sortOrders(List<OrderEntity> orders) {
    final copy = [...orders];
    copy.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return copy;
  }
}
