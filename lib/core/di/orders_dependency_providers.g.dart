// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_dependency_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ordersRemoteDataSource)
final ordersRemoteDataSourceProvider = OrdersRemoteDataSourceProvider._();

final class OrdersRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          OrdersRemoteDataSource,
          OrdersRemoteDataSource,
          OrdersRemoteDataSource
        >
    with $Provider<OrdersRemoteDataSource> {
  OrdersRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ordersRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ordersRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<OrdersRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OrdersRemoteDataSource create(Ref ref) {
    return ordersRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersRemoteDataSource>(value),
    );
  }
}

String _$ordersRemoteDataSourceHash() =>
    r'cb263af8fba0a65999a31773e7c98b8136e33358';

@ProviderFor(ordersRepository)
final ordersRepositoryProvider = OrdersRepositoryProvider._();

final class OrdersRepositoryProvider
    extends
        $FunctionalProvider<
          OrdersRepository,
          OrdersRepository,
          OrdersRepository
        >
    with $Provider<OrdersRepository> {
  OrdersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ordersRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ordersRepositoryHash();

  @$internal
  @override
  $ProviderElement<OrdersRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OrdersRepository create(Ref ref) {
    return ordersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OrdersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OrdersRepository>(value),
    );
  }
}

String _$ordersRepositoryHash() => r'be9cb3a2b4c63a1bc4c4dfad4e2fe1584101817f';

@ProviderFor(getOrdersUseCase)
final getOrdersUseCaseProvider = GetOrdersUseCaseProvider._();

final class GetOrdersUseCaseProvider
    extends
        $FunctionalProvider<
          GetOrdersUseCase,
          GetOrdersUseCase,
          GetOrdersUseCase
        >
    with $Provider<GetOrdersUseCase> {
  GetOrdersUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getOrdersUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getOrdersUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetOrdersUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetOrdersUseCase create(Ref ref) {
    return getOrdersUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetOrdersUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetOrdersUseCase>(value),
    );
  }
}

String _$getOrdersUseCaseHash() => r'025fed6672465ef7dfa35ce5728661baea977781';

@ProviderFor(createOrderUseCase)
final createOrderUseCaseProvider = CreateOrderUseCaseProvider._();

final class CreateOrderUseCaseProvider
    extends
        $FunctionalProvider<
          CreateOrderUseCase,
          CreateOrderUseCase,
          CreateOrderUseCase
        >
    with $Provider<CreateOrderUseCase> {
  CreateOrderUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createOrderUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createOrderUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateOrderUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateOrderUseCase create(Ref ref) {
    return createOrderUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateOrderUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateOrderUseCase>(value),
    );
  }
}

String _$createOrderUseCaseHash() =>
    r'b0b50256a3a612ee980f7ec81e7ffa9825b17e74';

@ProviderFor(updateOrderStatusUseCase)
final updateOrderStatusUseCaseProvider = UpdateOrderStatusUseCaseProvider._();

final class UpdateOrderStatusUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateOrderStatusUseCase,
          UpdateOrderStatusUseCase,
          UpdateOrderStatusUseCase
        >
    with $Provider<UpdateOrderStatusUseCase> {
  UpdateOrderStatusUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateOrderStatusUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateOrderStatusUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateOrderStatusUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateOrderStatusUseCase create(Ref ref) {
    return updateOrderStatusUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateOrderStatusUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateOrderStatusUseCase>(value),
    );
  }
}

String _$updateOrderStatusUseCaseHash() =>
    r'19ce6f34afa0ce3309abc43b9c6a7754e60b9855';
