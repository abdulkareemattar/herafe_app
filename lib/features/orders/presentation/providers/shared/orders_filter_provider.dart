import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'orders_filter_provider.g.dart';

enum OrderFilterType { all, active, completed, cancelled }

@riverpod
class OrdersFilter extends _$OrdersFilter {
  @override
  OrderFilterType build() => OrderFilterType.all;

  void setFilter(OrderFilterType filter) {
    state = filter;
  }
}
