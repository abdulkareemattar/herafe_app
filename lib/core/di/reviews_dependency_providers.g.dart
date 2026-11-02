// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reviews_dependency_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewsRemoteDataSource)
final reviewsRemoteDataSourceProvider = ReviewsRemoteDataSourceProvider._();

final class ReviewsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ReviewsRemoteDataSource,
          ReviewsRemoteDataSource,
          ReviewsRemoteDataSource
        >
    with $Provider<ReviewsRemoteDataSource> {
  ReviewsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ReviewsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReviewsRemoteDataSource create(Ref ref) {
    return reviewsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewsRemoteDataSource>(value),
    );
  }
}

String _$reviewsRemoteDataSourceHash() =>
    r'8ef15914c47fb200dcc79869a1d13f1a5b166bce';

@ProviderFor(reviewsRepository)
final reviewsRepositoryProvider = ReviewsRepositoryProvider._();

final class ReviewsRepositoryProvider
    extends
        $FunctionalProvider<
          ReviewsRepository,
          ReviewsRepository,
          ReviewsRepository
        >
    with $Provider<ReviewsRepository> {
  ReviewsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReviewsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReviewsRepository create(Ref ref) {
    return reviewsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewsRepository>(value),
    );
  }
}

String _$reviewsRepositoryHash() => r'f3f1681474404b30ec6db5e494eea80bcabe260b';

@ProviderFor(addReviewUseCase)
final addReviewUseCaseProvider = AddReviewUseCaseProvider._();

final class AddReviewUseCaseProvider
    extends
        $FunctionalProvider<
          AddReviewUseCase,
          AddReviewUseCase,
          AddReviewUseCase
        >
    with $Provider<AddReviewUseCase> {
  AddReviewUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addReviewUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addReviewUseCaseHash();

  @$internal
  @override
  $ProviderElement<AddReviewUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AddReviewUseCase create(Ref ref) {
    return addReviewUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddReviewUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddReviewUseCase>(value),
    );
  }
}

String _$addReviewUseCaseHash() => r'92c5e7a116d6c18253503305587a5d1389bea381';
