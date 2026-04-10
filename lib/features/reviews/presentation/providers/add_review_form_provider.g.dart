// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_review_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(addReviewForm)
final addReviewFormProvider = AddReviewFormProvider._();

final class AddReviewFormProvider
    extends $FunctionalProvider<FormGroup, FormGroup, FormGroup>
    with $Provider<FormGroup> {
  AddReviewFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addReviewFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addReviewFormHash();

  @$internal
  @override
  $ProviderElement<FormGroup> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FormGroup create(Ref ref) {
    return addReviewForm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormGroup value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormGroup>(value),
    );
  }
}

String _$addReviewFormHash() => r'4178019553679eefd257bf04c583e588b0920a91';
