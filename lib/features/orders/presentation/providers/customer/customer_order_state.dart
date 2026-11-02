import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';

part 'customer_order_state.freezed.dart';

enum CustomerOrderFilter {
  all,
  pending,
  accepted,
  inProgress,
  completed,
  cancelled,
}

@freezed
sealed class CustomerOrderState with _$CustomerOrderState {
  const factory CustomerOrderState.loading() = _CustomerOrderLoading;

  const factory CustomerOrderState.loaded({
    required List<OrderEntity> orders,
    @Default(CustomerOrderFilter.all) CustomerOrderFilter filter,
    @Default(false) bool isUpdating,
  }) = _CustomerOrderLoaded;

  const factory CustomerOrderState.error({required String message}) =
      _CustomerOrderError;
}

extension CustomerOrderStateX on CustomerOrderState {
  bool get isLoaded => maybeMap(loaded: (_) => true, orElse: () => false);

  bool get isUpdating =>
      maybeMap(loaded: (value) => value.isUpdating, orElse: () => false);

  List<OrderEntity> get allOrders =>
      maybeMap(loaded: (value) => value.orders, orElse: () => const []);

  CustomerOrderFilter get selectedFilter => maybeMap(
    loaded: (value) => value.filter,
    orElse: () => CustomerOrderFilter.all,
  );

  List<OrderEntity> get filteredOrders => maybeMap(
    loaded: (value) => _applyFilter(value.orders, value.filter),
    orElse: () => const [],
  );

  int get activeOrdersCount => allOrders.where(_isActive).length;

  int get pendingOrdersCount =>
      allOrders.where((order) => order.status == OrderStatus.pending).length;

  Map<CustomerOrderFilter, int> get filterCounts {
    final orders = allOrders;
    return {
      CustomerOrderFilter.all: orders.length,
      CustomerOrderFilter.pending:
          orders.where((order) => order.status == OrderStatus.pending).length,
      CustomerOrderFilter.accepted:
          orders.where((order) => order.status == OrderStatus.accepted).length,
      CustomerOrderFilter.inProgress: orders
          .where((order) => order.status == OrderStatus.inProgress)
          .length,
      CustomerOrderFilter.completed: orders
          .where((order) => order.status == OrderStatus.completed)
          .length,
      CustomerOrderFilter.cancelled: orders.where((order) {
        return order.status == OrderStatus.cancelled ||
            order.status == OrderStatus.rejected;
      }).length,
    };
  }

  static List<OrderEntity> _applyFilter(
    List<OrderEntity> orders,
    CustomerOrderFilter filter,
  ) {
    switch (filter) {
      case CustomerOrderFilter.all:
        return orders;
      case CustomerOrderFilter.pending:
        return orders.where((order) => order.status == OrderStatus.pending).toList();
      case CustomerOrderFilter.accepted:
        return orders.where((order) => order.status == OrderStatus.accepted).toList();
      case CustomerOrderFilter.inProgress:
        return orders
            .where((order) => order.status == OrderStatus.inProgress)
            .toList();
      case CustomerOrderFilter.completed:
        return orders.where((order) => order.status == OrderStatus.completed).toList();
      case CustomerOrderFilter.cancelled:
        return orders.where((order) {
          return order.status == OrderStatus.cancelled ||
              order.status == OrderStatus.rejected;
        }).toList();
    }
  }

  static bool _isActive(OrderEntity order) {
    return order.status == OrderStatus.pending ||
        order.status == OrderStatus.accepted ||
        order.status == OrderStatus.inProgress;
  }
}
