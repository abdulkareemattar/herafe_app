// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanProfile)
final craftsmanProfileProvider = CraftsmanProfileProvider._();

final class CraftsmanProfileProvider
    extends $AsyncNotifierProvider<CraftsmanProfile, CraftsmanProfileEntity?> {
  CraftsmanProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftsmanProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftsmanProfileHash();

  @$internal
  @override
  CraftsmanProfile create() => CraftsmanProfile();
}

String _$craftsmanProfileHash() => r'327d858c7931ce7f54c33304dbc6356dc577b9b6';

abstract class _$CraftsmanProfile
    extends $AsyncNotifier<CraftsmanProfileEntity?> {
  FutureOr<CraftsmanProfileEntity?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CraftsmanProfileEntity?>,
              CraftsmanProfileEntity?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CraftsmanProfileEntity?>,
                CraftsmanProfileEntity?
              >,
              AsyncValue<CraftsmanProfileEntity?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
