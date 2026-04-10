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
    extends $NotifierProvider<OrdersFilter, String> {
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
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$ordersFilterHash() => r'12aebe4282a2e6f83232f56cdc71880095ba09c9';

abstract class _$OrdersFilter extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
