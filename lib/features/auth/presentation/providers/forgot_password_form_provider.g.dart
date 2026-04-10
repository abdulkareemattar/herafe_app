// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(forgotPasswordForm)
final forgotPasswordFormProvider = ForgotPasswordFormProvider._();

final class ForgotPasswordFormProvider
    extends $FunctionalProvider<FormGroup, FormGroup, FormGroup>
    with $Provider<FormGroup> {
  ForgotPasswordFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgotPasswordFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgotPasswordFormHash();

  @$internal
  @override
  $ProviderElement<FormGroup> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FormGroup create(Ref ref) {
    return forgotPasswordForm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormGroup value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormGroup>(value),
    );
  }
}

String _$forgotPasswordFormHash() =>
    r'757303f5c96e0cd4907c0b4c99b22d6e963e3dab';
