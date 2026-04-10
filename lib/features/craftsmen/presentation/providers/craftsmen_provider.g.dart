// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsmen_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Craftsmen)
final craftsmenProvider = CraftsmenFamily._();

final class CraftsmenProvider
    extends $AsyncNotifierProvider<Craftsmen, List<CraftsmanSummaryEntity>> {
  CraftsmenProvider._({
    required CraftsmenFamily super.from,
    required ({
      int? craftId,
      String? city,
      double? minRating,
      bool? onlyAvailable,
      bool? onlyVerified,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'craftsmenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$craftsmenHash();

  @override
  String toString() {
    return r'craftsmenProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  Craftsmen create() => Craftsmen();

  @override
  bool operator ==(Object other) {
    return other is CraftsmenProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$craftsmenHash() => r'b76239046243baa36574b0e5d557d41e07791646';

final class CraftsmenFamily extends $Family
    with
        $ClassFamilyOverride<
          Craftsmen,
          AsyncValue<List<CraftsmanSummaryEntity>>,
          List<CraftsmanSummaryEntity>,
          FutureOr<List<CraftsmanSummaryEntity>>,
          ({
            int? craftId,
            String? city,
            double? minRating,
            bool? onlyAvailable,
            bool? onlyVerified,
          })
        > {
  CraftsmenFamily._()
    : super(
        retry: null,
        name: r'craftsmenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CraftsmenProvider call({
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) => CraftsmenProvider._(
    argument: (
      craftId: craftId,
      city: city,
      minRating: minRating,
      onlyAvailable: onlyAvailable,
      onlyVerified: onlyVerified,
    ),
    from: this,
  );

  @override
  String toString() => r'craftsmenProvider';
}

abstract class _$Craftsmen
    extends $AsyncNotifier<List<CraftsmanSummaryEntity>> {
  late final _$args =
      ref.$arg
          as ({
            int? craftId,
            String? city,
            double? minRating,
            bool? onlyAvailable,
            bool? onlyVerified,
          });
  int? get craftId => _$args.craftId;
  String? get city => _$args.city;
  double? get minRating => _$args.minRating;
  bool? get onlyAvailable => _$args.onlyAvailable;
  bool? get onlyVerified => _$args.onlyVerified;

  FutureOr<List<CraftsmanSummaryEntity>> build({
    int? craftId,
    String? city,
    double? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  });
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<CraftsmanSummaryEntity>>,
              List<CraftsmanSummaryEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CraftsmanSummaryEntity>>,
                List<CraftsmanSummaryEntity>
              >,
              AsyncValue<List<CraftsmanSummaryEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(
      ref,
      () => build(
        craftId: _$args.craftId,
        city: _$args.city,
        minRating: _$args.minRating,
        onlyAvailable: _$args.onlyAvailable,
        onlyVerified: _$args.onlyVerified,
      ),
    );
  }
}

@ProviderFor(SelectedCategory)
final selectedCategoryProvider = SelectedCategoryProvider._();

final class SelectedCategoryProvider
    extends $NotifierProvider<SelectedCategory, int?> {
  SelectedCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryHash();

  @$internal
  @override
  SelectedCategory create() => SelectedCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$selectedCategoryHash() => r'c341262f67e9d481e5fd33fa959c1f0cea7d2a08';

abstract class _$SelectedCategory extends $Notifier<int?> {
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
