// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empty.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(emptyConfig)
final emptyConfigProvider = EmptyConfigProvider._();

final class EmptyConfigProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  EmptyConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'emptyConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$emptyConfigHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return emptyConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$emptyConfigHash() => r'6985c243b6d1737c4c43abad72f2a3550ae63451';
