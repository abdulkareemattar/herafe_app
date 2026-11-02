// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_filters_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeCity)
final homeCityProvider = HomeCityProvider._();

final class HomeCityProvider extends $NotifierProvider<HomeCity, String?> {
  HomeCityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeCityProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeCityHash();

  @$internal
  @override
  HomeCity create() => HomeCity();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$homeCityHash() => r'53d5c7c2cd1134fad70df4319ad5d825af3fefc0';

abstract class _$HomeCity extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(HomeCraft)
final homeCraftProvider = HomeCraftProvider._();

final class HomeCraftProvider extends $NotifierProvider<HomeCraft, int?> {
  HomeCraftProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeCraftProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeCraftHash();

  @$internal
  @override
  HomeCraft create() => HomeCraft();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$homeCraftHash() => r'c83e2059523cec74078e2ab9c3be7ca0f65d860f';

abstract class _$HomeCraft extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
