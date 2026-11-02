// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CompleteProfileNotifier)
final completeProfileProvider = CompleteProfileNotifierProvider._();

final class CompleteProfileNotifierProvider
    extends $AsyncNotifierProvider<CompleteProfileNotifier, void> {
  CompleteProfileNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completeProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completeProfileNotifierHash();

  @$internal
  @override
  CompleteProfileNotifier create() => CompleteProfileNotifier();
}

String _$completeProfileNotifierHash() =>
    r'ac72ba62d255af59e13c79bda619174c10044c9f';

abstract class _$CompleteProfileNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
