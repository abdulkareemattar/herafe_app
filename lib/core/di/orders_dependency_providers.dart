import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/orders/data/datasources/orders_remote_datasource.dart';
import 'package:harafi/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:harafi/features/orders/domain/repositories/orders_repository.dart';
import 'package:harafi/features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:harafi/features/orders/domain/usecases/create_order_usecase.dart';
import 'package:harafi/features/orders/domain/usecases/update_order_status_usecase.dart';

part 'orders_dependency_providers.g.dart';

@riverpod
OrdersRemoteDataSource ordersRemoteDataSource(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return OrdersRemoteDataSourceImpl(supabaseClient);
}

@riverpod
OrdersRepository ordersRepository(Ref ref) {
  final remoteDataSource = ref.watch(ordersRemoteDataSourceProvider);
  return OrdersRepositoryImpl(remoteDataSource);
}

@riverpod
GetOrdersUseCase getOrdersUseCase(Ref ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return GetOrdersUseCase(repository);
}

@riverpod
CreateOrderUseCase createOrderUseCase(Ref ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return CreateOrderUseCase(repository);
}

@riverpod
UpdateOrderStatusUseCase updateOrderStatusUseCase(Ref ref) {
  final repository = ref.watch(ordersRepositoryProvider);
  return UpdateOrderStatusUseCase(repository);
}
