// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_profile_editor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CraftsmanProfileEditor)
final craftsmanProfileEditorProvider = CraftsmanProfileEditorProvider._();

final class CraftsmanProfileEditorProvider
    extends
        $AsyncNotifierProvider<
          CraftsmanProfileEditor,
          CraftsmanProfileEditorState
        > {
  CraftsmanProfileEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'craftsmanProfileEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$craftsmanProfileEditorHash();

  @$internal
  @override
  CraftsmanProfileEditor create() => CraftsmanProfileEditor();
}

String _$craftsmanProfileEditorHash() =>
    r'e385cea7d6ec0d48ec3e23ab8138793bbcb773e4';

abstract class _$CraftsmanProfileEditor
    extends $AsyncNotifier<CraftsmanProfileEditorState> {
  FutureOr<CraftsmanProfileEditorState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CraftsmanProfileEditorState>,
              CraftsmanProfileEditorState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CraftsmanProfileEditorState>,
                CraftsmanProfileEditorState
              >,
              AsyncValue<CraftsmanProfileEditorState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
