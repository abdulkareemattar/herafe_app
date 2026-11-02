// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_order_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanOrderNotifier)
final craftsmanOrderProvider = CraftsmanOrderNotifierProvider._();

final class CraftsmanOrderNotifierProvider
    extends
        $AsyncNotifierProvider<CraftsmanOrderNotifier, CraftsmanOrderState> {
  CraftsmanOrderNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftsmanOrderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftsmanOrderNotifierHash();

  @$internal
  @override
  CraftsmanOrderNotifier create() => CraftsmanOrderNotifier();
}

String _$craftsmanOrderNotifierHash() =>
    r'32bb8e0d6bc8d45bcd72634bc2b01ee60ed6214c';

abstract class _$CraftsmanOrderNotifier
    extends $AsyncNotifier<CraftsmanOrderState> {
  FutureOr<CraftsmanOrderState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CraftsmanOrderState>, CraftsmanOrderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CraftsmanOrderState>, CraftsmanOrderState>,
              AsyncValue<CraftsmanOrderState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
