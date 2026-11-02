// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CreateOrder)
final createOrderProvider = CreateOrderProvider._();

final class CreateOrderProvider
    extends $NotifierProvider<CreateOrder, AsyncValue<void>> {
  CreateOrderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createOrderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createOrderHash();

  @$internal
  @override
  CreateOrder create() => CreateOrder();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<void> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<void>>(value),
    );
  }
}

String _$createOrderHash() => r'0c3b6ebadae529f05ded49cbc1909e41446b27e0';

abstract class _$CreateOrder extends $Notifier<AsyncValue<void>> {
  AsyncValue<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, AsyncValue<void>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, AsyncValue<void>>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
