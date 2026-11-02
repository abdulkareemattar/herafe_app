// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_profile_dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanProfileDashboard)
final craftsmanProfileDashboardProvider = CraftsmanProfileDashboardProvider._();

final class CraftsmanProfileDashboardProvider
    extends
        $AsyncNotifierProvider<
          CraftsmanProfileDashboard,
          CraftsmanProfileDashboardData
        > {
  CraftsmanProfileDashboardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftsmanProfileDashboardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftsmanProfileDashboardHash();

  @$internal
  @override
  CraftsmanProfileDashboard create() => CraftsmanProfileDashboard();
}

String _$craftsmanProfileDashboardHash() =>
    r'8cd164a069bce0ac7bdba3b6742ff67c2db2bf75';

abstract class _$CraftsmanProfileDashboard
    extends $AsyncNotifier<CraftsmanProfileDashboardData> {
  FutureOr<CraftsmanProfileDashboardData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CraftsmanProfileDashboardData>,
              CraftsmanProfileDashboardData
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CraftsmanProfileDashboardData>,
                CraftsmanProfileDashboardData
              >,
              AsyncValue<CraftsmanProfileDashboardData>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
