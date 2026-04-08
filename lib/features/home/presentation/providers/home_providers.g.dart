// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(categories)
final categoriesProvider = CategoriesProvider._();

final class CategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CategoryEntity>>,
          List<CategoryEntity>,
          FutureOr<List<CategoryEntity>>
        >
    with
        $FutureModifier<List<CategoryEntity>>,
        $FutureProvider<List<CategoryEntity>> {
  CategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<CategoryEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CategoryEntity>> create(Ref ref) {
    return categories(ref);
  }
}

String _$categoriesHash() => r'8ec89a4252db7d0d0fe2f938ed5a93f0cce7b589';

@ProviderFor(topCraftsmen)
final topCraftsmenProvider = TopCraftsmenProvider._();

final class TopCraftsmenProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CraftsmanEntity>>,
          List<CraftsmanEntity>,
          FutureOr<List<CraftsmanEntity>>
        >
    with
        $FutureModifier<List<CraftsmanEntity>>,
        $FutureProvider<List<CraftsmanEntity>> {
  TopCraftsmenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topCraftsmenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topCraftsmenHash();

  @$internal
  @override
  $FutureProviderElement<List<CraftsmanEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CraftsmanEntity>> create(Ref ref) {
    return topCraftsmen(ref);
  }
}

String _$topCraftsmenHash() => r'27afe33430f668aeea1b06e2085000190a575f6f';
