// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_analytics_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanAnalyticsFilter)
final craftsmanAnalyticsFilterProvider = CraftsmanAnalyticsFilterProvider._();

final class CraftsmanAnalyticsFilterProvider
    extends $NotifierProvider<CraftsmanAnalyticsFilter, AnalyticsTimeFilter> {
  CraftsmanAnalyticsFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftsmanAnalyticsFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftsmanAnalyticsFilterHash();

  @$internal
  @override
  CraftsmanAnalyticsFilter create() => CraftsmanAnalyticsFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnalyticsTimeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnalyticsTimeFilter>(value),
    );
  }
}

String _$craftsmanAnalyticsFilterHash() =>
    r'1a53d7357bcf3f8a94c21a9ef12e33862c8ce206';

abstract class _$CraftsmanAnalyticsFilter
    extends $Notifier<AnalyticsTimeFilter> {
  AnalyticsTimeFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AnalyticsTimeFilter, AnalyticsTimeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AnalyticsTimeFilter, AnalyticsTimeFilter>,
              AnalyticsTimeFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(craftsmanAnalytics)
final craftsmanAnalyticsProvider = CraftsmanAnalyticsFamily._();

final class CraftsmanAnalyticsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CraftsmanAnalyticsEntity>,
          CraftsmanAnalyticsEntity,
          FutureOr<CraftsmanAnalyticsEntity>
        >
    with
        $FutureModifier<CraftsmanAnalyticsEntity>,
        $FutureProvider<CraftsmanAnalyticsEntity> {
  CraftsmanAnalyticsProvider._({
    required CraftsmanAnalyticsFamily super.from,
    required AnalyticsTimeFilter super.argument,
  }) : super(
         retry: null,
         name: r'craftsmanAnalyticsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$craftsmanAnalyticsHash();

  @override
  String toString() {
    return r'craftsmanAnalyticsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CraftsmanAnalyticsEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CraftsmanAnalyticsEntity> create(Ref ref) {
    final argument = this.argument as AnalyticsTimeFilter;
    return craftsmanAnalytics(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CraftsmanAnalyticsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$craftsmanAnalyticsHash() =>
    r'94dea1f31f8e4db7ec325a410f694a18906ee35d';

final class CraftsmanAnalyticsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<CraftsmanAnalyticsEntity>,
          AnalyticsTimeFilter
        > {
  CraftsmanAnalyticsFamily._()
    : super(
        retry: null,
        name: r'craftsmanAnalyticsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CraftsmanAnalyticsProvider call(AnalyticsTimeFilter filter) =>
      CraftsmanAnalyticsProvider._(argument: filter, from: this);

  @override
  String toString() => r'craftsmanAnalyticsProvider';
}
