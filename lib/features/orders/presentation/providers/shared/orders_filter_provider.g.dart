// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrdersFilter)
final ordersFilterProvider = OrdersFilterProvider._();

final class OrdersFilterProvider
    extends $NotifierProvider<OrdersFilter, OrderFilterType> {
  OrdersFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ordersFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ordersFilterHash();

  @$internal
  @override
  OrdersFilter create() => OrdersFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrderFilterType value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrderFilterType>(value),
    );
  }
}

String _$ordersFilterHash() => r'dd5a132558c089a5fbe9558bea5c1a7549f86e66';

abstract class _$OrdersFilter extends $Notifier<OrderFilterType> {
  OrderFilterType build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<OrderFilterType, OrderFilterType>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OrderFilterType, OrderFilterType>,
              OrderFilterType,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
