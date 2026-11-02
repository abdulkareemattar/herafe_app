// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_profile_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(completeProfileForm)
final completeProfileFormProvider = CompleteProfileFormProvider._();

final class CompleteProfileFormProvider
    extends $FunctionalProvider<FormGroup, FormGroup, FormGroup>
    with $Provider<FormGroup> {
  CompleteProfileFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completeProfileFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completeProfileFormHash();

  @$internal
  @override
  $ProviderElement<FormGroup> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FormGroup create(Ref ref) {
    return completeProfileForm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormGroup value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormGroup>(value),
    );
  }
}

String _$completeProfileFormHash() =>
    r'8e97693a4d6e489a668b62bad7dc0e7442244328';
