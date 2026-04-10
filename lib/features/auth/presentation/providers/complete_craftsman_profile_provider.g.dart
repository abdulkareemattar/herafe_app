// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_craftsman_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CompleteCraftsmanProfile)
final completeCraftsmanProfileProvider = CompleteCraftsmanProfileProvider._();

final class CompleteCraftsmanProfileProvider
    extends $NotifierProvider<CompleteCraftsmanProfile, AsyncValue<void>> {
  CompleteCraftsmanProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completeCraftsmanProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completeCraftsmanProfileHash();

  @$internal
  @override
  CompleteCraftsmanProfile create() => CompleteCraftsmanProfile();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<void> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<void>>(value),
    );
  }
}

String _$completeCraftsmanProfileHash() =>
    r'1fed4b6d3499c152a9e615297ee2f04faca5e73f';

abstract class _$CompleteCraftsmanProfile extends $Notifier<AsyncValue<void>> {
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
