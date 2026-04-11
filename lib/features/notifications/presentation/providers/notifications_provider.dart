import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/notification_entity.dart';
import 'package:harafi/core/di/notifications_dependency_providers.dart';

part 'notifications_provider.g.dart';

@riverpod
class Notifications extends _$Notifications {
  @override
  FutureOr<List<NotificationEntity>> build() async {
    final useCase = ref.watch(getNotificationsUseCaseProvider);
    final result = await useCase();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (notifications) => notifications,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final useCase = ref.read(getNotificationsUseCaseProvider);
    final result = await useCase();

    state = result.fold(
      (failure) => AsyncError(failure.message, StackTrace.current),
      (notifications) => AsyncData(notifications),
    );
  }

  Future<void> markAsRead(String id) async {
    final useCase = ref.read(markNotificationAsReadUseCaseProvider);
    final result = await useCase(id);

    result.fold(
      (failure) {
        // Here you would typically show a snackbar or log the error
      },
      (_) {
        if (state.hasValue) {
          state = AsyncData(
            state.value!.map((n) {
              if (n.id == id) {
                return n.copyWith(isRead: true);
              }
              return n;
            }).toList(),
          );
        }
      },
    );
  }

  Future<void> markAllAsRead() async {
    final useCase = ref.read(markAllNotificationsAsReadUseCaseProvider);
    final result = await useCase();

    result.fold(
      (failure) {
        // Error handling
      },
      (_) {
        if (state.hasValue) {
          state = AsyncData(
            state.value!.map((n) => n.copyWith(isRead: true)).toList(),
          );
        }
      },
    );
  }
}
