// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_crafts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(craftRemoteDataSource)
final craftRemoteDataSourceProvider = CraftRemoteDataSourceProvider._();

final class CraftRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          CraftRemoteDataSource,
          CraftRemoteDataSource,
          CraftRemoteDataSource
        >
    with $Provider<CraftRemoteDataSource> {
  CraftRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<CraftRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CraftRemoteDataSource create(Ref ref) {
    return craftRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CraftRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CraftRemoteDataSource>(value),
    );
  }
}

String _$craftRemoteDataSourceHash() =>
    r'd7e23ed24dc7f8844bbcd4b7b3c1273b0d2b9cd8';

@ProviderFor(craftRepository)
final craftRepositoryProvider = CraftRepositoryProvider._();

final class CraftRepositoryProvider
    extends
        $FunctionalProvider<CraftRepository, CraftRepository, CraftRepository>
    with $Provider<CraftRepository> {
  CraftRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftRepositoryHash();

  @$internal
  @override
  $ProviderElement<CraftRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CraftRepository create(Ref ref) {
    return craftRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CraftRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CraftRepository>(value),
    );
  }
}

String _$craftRepositoryHash() => r'ed9b09c1327068c55637d5ea8052bfad5cc54fce';

@ProviderFor(getActiveCraftsUsecase)
final getActiveCraftsUsecaseProvider = GetActiveCraftsUsecaseProvider._();

final class GetActiveCraftsUsecaseProvider
    extends
        $FunctionalProvider<
          GetActiveCraftsUsecase,
          GetActiveCraftsUsecase,
          GetActiveCraftsUsecase
        >
    with $Provider<GetActiveCraftsUsecase> {
  GetActiveCraftsUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getActiveCraftsUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getActiveCraftsUsecaseHash();

  @$internal
  @override
  $ProviderElement<GetActiveCraftsUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetActiveCraftsUsecase create(Ref ref) {
    return getActiveCraftsUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetActiveCraftsUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetActiveCraftsUsecase>(value),
    );
  }
}

String _$getActiveCraftsUsecaseHash() =>
    r'0800f6f854575838fa8f632ba7a1b0ec80dfb433';

@ProviderFor(ActiveCrafts)
final activeCraftsProvider = ActiveCraftsProvider._();

final class ActiveCraftsProvider
    extends $AsyncNotifierProvider<ActiveCrafts, List<CraftEntity>> {
  ActiveCraftsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeCraftsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeCraftsHash();

  @$internal
  @override
  ActiveCrafts create() => ActiveCrafts();
}

String _$activeCraftsHash() => r'e6c66f7ba9e66b94b23218b48520490e7f8d6b4b';

abstract class _$ActiveCrafts extends $AsyncNotifier<List<CraftEntity>> {
  FutureOr<List<CraftEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<CraftEntity>>, List<CraftEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<CraftEntity>>, List<CraftEntity>>,
              AsyncValue<List<CraftEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
