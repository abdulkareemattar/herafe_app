// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_profile_dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomerProfileDashboard)
final customerProfileDashboardProvider = CustomerProfileDashboardProvider._();

final class CustomerProfileDashboardProvider
    extends
        $AsyncNotifierProvider<
          CustomerProfileDashboard,
          CustomerProfileDashboardData
        > {
  CustomerProfileDashboardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerProfileDashboardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerProfileDashboardHash();

  @$internal
  @override
  CustomerProfileDashboard create() => CustomerProfileDashboard();
}

String _$customerProfileDashboardHash() =>
    r'184f471b4bf9ed4c7af43c8e2d5aca2e861fc488';

abstract class _$CustomerProfileDashboard
    extends $AsyncNotifier<CustomerProfileDashboardData> {
  FutureOr<CustomerProfileDashboardData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CustomerProfileDashboardData>,
              CustomerProfileDashboardData
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CustomerProfileDashboardData>,
                CustomerProfileDashboardData
              >,
              AsyncValue<CustomerProfileDashboardData>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(appVersion)
final appVersionProvider = AppVersionProvider._();

final class AppVersionProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  AppVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appVersionHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return appVersion(ref);
  }
}

String _$appVersionHash() => r'6868640a3d88b4c876e42e774c0d8a29989fe990';
