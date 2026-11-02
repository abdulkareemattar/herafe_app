// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_order_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomerOrderNotifier)
final customerOrderProvider = CustomerOrderNotifierProvider._();

final class CustomerOrderNotifierProvider
    extends $AsyncNotifierProvider<CustomerOrderNotifier, CustomerOrderState> {
  CustomerOrderNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerOrderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerOrderNotifierHash();

  @$internal
  @override
  CustomerOrderNotifier create() => CustomerOrderNotifier();
}

String _$customerOrderNotifierHash() =>
    r'a396b0624131b35b5de9448d7af8e0b5fa0aaa93';

abstract class _$CustomerOrderNotifier
    extends $AsyncNotifier<CustomerOrderState> {
  FutureOr<CustomerOrderState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CustomerOrderState>, CustomerOrderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomerOrderState>, CustomerOrderState>,
              AsyncValue<CustomerOrderState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
