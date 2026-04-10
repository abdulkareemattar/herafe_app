import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'orders_filter_provider.g.dart';

@riverpod
class OrdersFilter extends _$OrdersFilter {
  @override
  String build() => 'الكل';

  void setFilter(String filter) {
    state = filter;
  }
}
