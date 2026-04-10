// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchFilter)
final searchFilterProvider = SearchFilterProvider._();

final class SearchFilterProvider
    extends $NotifierProvider<SearchFilter, SearchFilterState> {
  SearchFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchFilterHash();

  @$internal
  @override
  SearchFilter create() => SearchFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchFilterState>(value),
    );
  }
}

String _$searchFilterHash() => r'7221d013fcfe08730969c3fe058a92e702abde0a';

abstract class _$SearchFilter extends $Notifier<SearchFilterState> {
  SearchFilterState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<SearchFilterState, SearchFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SearchFilterState, SearchFilterState>,
              SearchFilterState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
