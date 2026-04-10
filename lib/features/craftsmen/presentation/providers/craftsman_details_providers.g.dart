// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_details_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanPortfolio)
final craftsmanPortfolioProvider = CraftsmanPortfolioFamily._();

final class CraftsmanPortfolioProvider
    extends
        $AsyncNotifierProvider<CraftsmanPortfolio, List<PortfolioItemEntity>> {
  CraftsmanPortfolioProvider._({
    required CraftsmanPortfolioFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'craftsmanPortfolioProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$craftsmanPortfolioHash();

  @override
  String toString() {
    return r'craftsmanPortfolioProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CraftsmanPortfolio create() => CraftsmanPortfolio();

  @override
  bool operator ==(Object other) {
    return other is CraftsmanPortfolioProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$craftsmanPortfolioHash() =>
    r'86cdcec2ce3bdebb1aa3b857d046fc71d1f207f5';

final class CraftsmanPortfolioFamily extends $Family
    with
        $ClassFamilyOverride<
          CraftsmanPortfolio,
          AsyncValue<List<PortfolioItemEntity>>,
          List<PortfolioItemEntity>,
          FutureOr<List<PortfolioItemEntity>>,
          String
        > {
  CraftsmanPortfolioFamily._()
    : super(
        retry: null,
        name: r'craftsmanPortfolioProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CraftsmanPortfolioProvider call(String craftsmanId) =>
      CraftsmanPortfolioProvider._(argument: craftsmanId, from: this);

  @override
  String toString() => r'craftsmanPortfolioProvider';
}

abstract class _$CraftsmanPortfolio
    extends $AsyncNotifier<List<PortfolioItemEntity>> {
  late final _$args = ref.$arg as String;
  String get craftsmanId => _$args;

  FutureOr<List<PortfolioItemEntity>> build(String craftsmanId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<PortfolioItemEntity>>,
              List<PortfolioItemEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<PortfolioItemEntity>>,
                List<PortfolioItemEntity>
              >,
              AsyncValue<List<PortfolioItemEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(CraftsmanReviews)
final craftsmanReviewsProvider = CraftsmanReviewsFamily._();

final class CraftsmanReviewsProvider
    extends $AsyncNotifierProvider<CraftsmanReviews, List<ReviewEntity>> {
  CraftsmanReviewsProvider._({
    required CraftsmanReviewsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'craftsmanReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$craftsmanReviewsHash();

  @override
  String toString() {
    return r'craftsmanReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CraftsmanReviews create() => CraftsmanReviews();

  @override
  bool operator ==(Object other) {
    return other is CraftsmanReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$craftsmanReviewsHash() => r'cdf6a04327fb374bcf0228ff5bb8099c0dcf1e77';

final class CraftsmanReviewsFamily extends $Family
    with
        $ClassFamilyOverride<
          CraftsmanReviews,
          AsyncValue<List<ReviewEntity>>,
          List<ReviewEntity>,
          FutureOr<List<ReviewEntity>>,
          String
        > {
  CraftsmanReviewsFamily._()
    : super(
        retry: null,
        name: r'craftsmanReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CraftsmanReviewsProvider call(String craftsmanId) =>
      CraftsmanReviewsProvider._(argument: craftsmanId, from: this);

  @override
  String toString() => r'craftsmanReviewsProvider';
}

abstract class _$CraftsmanReviews extends $AsyncNotifier<List<ReviewEntity>> {
  late final _$args = ref.$arg as String;
  String get craftsmanId => _$args;

  FutureOr<List<ReviewEntity>> build(String craftsmanId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ReviewEntity>>, List<ReviewEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ReviewEntity>>, List<ReviewEntity>>,
              AsyncValue<List<ReviewEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
