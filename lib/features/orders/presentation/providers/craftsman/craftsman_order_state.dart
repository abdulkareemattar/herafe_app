import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';

part 'craftsman_order_state.freezed.dart';

enum CraftsmanOrderFilter {
  all,
  pending,
  accepted,
  inProgress,
  completed,
  rejected,
}

@freezed
sealed class CraftsmanOrderState with _$CraftsmanOrderState {
  const factory CraftsmanOrderState.loading() = _CraftsmanOrderLoading;

  const factory CraftsmanOrderState.loaded({
    required List<OrderEntity> orders,
    required String craftsmanName,
    @Default(CraftsmanOrderFilter.all) CraftsmanOrderFilter filter,
    @Default(false) bool isUpdating,
  }) = _CraftsmanOrderLoaded;

  const factory CraftsmanOrderState.error({required String message}) =
      _CraftsmanOrderError;
}

extension CraftsmanOrderStateX on CraftsmanOrderState {
  bool get isLoaded => maybeMap(loaded: (_) => true, orElse: () => false);

  bool get isUpdating =>
      maybeMap(loaded: (value) => value.isUpdating, orElse: () => false);

  List<OrderEntity> get allOrders =>
      maybeMap(loaded: (value) => value.orders, orElse: () => const []);

  String get craftsmanName => maybeMap(
    loaded: (value) => value.craftsmanName,
    orElse: () => 'الحرفي',
  );

  CraftsmanOrderFilter get selectedFilter => maybeMap(
    loaded: (value) => value.filter,
    orElse: () => CraftsmanOrderFilter.all,
  );

  List<OrderEntity> get filteredOrders => maybeMap(
    loaded: (value) => _applyFilter(value.orders, value.filter),
    orElse: () => const [],
  );

  int get newOrdersCount =>
      allOrders.where((order) => order.status == OrderStatus.pending).length;

  int get activeOrdersCount => allOrders.where((order) {
    return order.status == OrderStatus.accepted ||
        order.status == OrderStatus.inProgress;
  }).length;

  int get completedOrdersCount =>
      allOrders.where((order) => order.status == OrderStatus.completed).length;

  double get totalEarnings {
    final completedOrders = allOrders
        .where((order) => order.status == OrderStatus.completed)
        .toList();

    return completedOrders.fold(0.0, (sum, order) {
      final finalAmount = order.finalPrice ?? order.quotedPrice ?? 0.0;
      return sum + finalAmount;
    });
  }

  Map<CraftsmanOrderFilter, int> get filterCounts {
    final orders = allOrders;
    return {
      CraftsmanOrderFilter.all: orders.length,
      CraftsmanOrderFilter.pending:
          orders.where((order) => order.status == OrderStatus.pending).length,
      CraftsmanOrderFilter.accepted:
          orders.where((order) => order.status == OrderStatus.accepted).length,
      CraftsmanOrderFilter.inProgress: orders
          .where((order) => order.status == OrderStatus.inProgress)
          .length,
      CraftsmanOrderFilter.completed: orders
          .where((order) => order.status == OrderStatus.completed)
          .length,
      CraftsmanOrderFilter.rejected:
          orders.where((order) => order.status == OrderStatus.rejected).length,
    };
  }

  static List<OrderEntity> _applyFilter(
    List<OrderEntity> orders,
    CraftsmanOrderFilter filter,
  ) {
    switch (filter) {
      case CraftsmanOrderFilter.all:
        return orders;
      case CraftsmanOrderFilter.pending:
        return orders.where((order) => order.status == OrderStatus.pending).toList();
      case CraftsmanOrderFilter.accepted:
        return orders.where((order) => order.status == OrderStatus.accepted).toList();
      case CraftsmanOrderFilter.inProgress:
        return orders
            .where((order) => order.status == OrderStatus.inProgress)
            .toList();
      case CraftsmanOrderFilter.completed:
        return orders.where((order) => order.status == OrderStatus.completed).toList();
      case CraftsmanOrderFilter.rejected:
        return orders.where((order) => order.status == OrderStatus.rejected).toList();
    }
  }
}
