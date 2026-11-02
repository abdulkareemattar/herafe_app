// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_profile_editor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomerProfileEditor)
final customerProfileEditorProvider = CustomerProfileEditorProvider._();

final class CustomerProfileEditorProvider
    extends
        $AsyncNotifierProvider<
          CustomerProfileEditor,
          CustomerProfileEditorState
        > {
  CustomerProfileEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerProfileEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerProfileEditorHash();

  @$internal
  @override
  CustomerProfileEditor create() => CustomerProfileEditor();
}

String _$customerProfileEditorHash() =>
    r'9361a5f1741cfde31c0055191f2504186b631740';

abstract class _$CustomerProfileEditor
    extends $AsyncNotifier<CustomerProfileEditorState> {
  FutureOr<CustomerProfileEditorState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CustomerProfileEditorState>,
              CustomerProfileEditorState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CustomerProfileEditorState>,
                CustomerProfileEditorState
              >,
              AsyncValue<CustomerProfileEditorState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
