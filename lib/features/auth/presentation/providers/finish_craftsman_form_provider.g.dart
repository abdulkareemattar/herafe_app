// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finish_craftsman_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(finishCraftsmanForm)
final finishCraftsmanFormProvider = FinishCraftsmanFormProvider._();

final class FinishCraftsmanFormProvider
    extends $FunctionalProvider<FormGroup, FormGroup, FormGroup>
    with $Provider<FormGroup> {
  FinishCraftsmanFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'finishCraftsmanFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$finishCraftsmanFormHash();

  @$internal
  @override
  $ProviderElement<FormGroup> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FormGroup create(Ref ref) {
    return finishCraftsmanForm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormGroup value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormGroup>(value),
    );
  }
}

String _$finishCraftsmanFormHash() =>
    r'a26a64a84420cd213b4fda161cb09bce5536a77f';
