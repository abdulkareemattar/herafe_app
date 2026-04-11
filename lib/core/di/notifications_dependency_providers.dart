import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'package:harafi/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:harafi/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:harafi/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:harafi/features/notifications/domain/usecases/mark_as_read_usecase.dart';
import 'package:harafi/features/notifications/domain/usecases/mark_all_as_read_usecase.dart';

part 'notifications_dependency_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationsRemoteDataSource notificationsRemoteDataSource(Ref ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return NotificationsRemoteDataSourceImpl(supabase);
}

@Riverpod(keepAlive: true)
NotificationsRepository notificationsRepository(Ref ref) {
  final remoteDataSource = ref.watch(notificationsRemoteDataSourceProvider);
  return NotificationsRepositoryImpl(remoteDataSource);
}

@Riverpod(keepAlive: true)
GetNotificationsUseCase getNotificationsUseCase(Ref ref) {
  final repository = ref.watch(notificationsRepositoryProvider);
  return GetNotificationsUseCase(repository);
}

@Riverpod(keepAlive: true)
MarkNotificationAsReadUseCase markNotificationAsReadUseCase(Ref ref) {
  final repository = ref.watch(notificationsRepositoryProvider);
  return MarkNotificationAsReadUseCase(repository);
}

@Riverpod(keepAlive: true)
MarkAllNotificationsAsReadUseCase markAllNotificationsAsReadUseCase(Ref ref) {
  final repository = ref.watch(notificationsRepositoryProvider);
  return MarkAllNotificationsAsReadUseCase(repository);
}
