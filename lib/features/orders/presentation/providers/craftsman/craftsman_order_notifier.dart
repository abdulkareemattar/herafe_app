import 'package:harafi/core/di/orders_dependency_providers.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'craftsman_order_state.dart';

part 'craftsman_order_notifier.g.dart';

final craftsmanOrderNotifierProvider = craftsmanOrderProvider;

@riverpod
class CraftsmanOrderNotifier extends _$CraftsmanOrderNotifier {
  @override
  FutureOr<CraftsmanOrderState> build() async {
    return _loadOrders();
  }

  Future<void> refreshOrders() async {
    final filter =
        state.asData?.value.maybeMap(
          loaded: (value) => value.filter,
          orElse: () => CraftsmanOrderFilter.all,
        ) ??
        CraftsmanOrderFilter.all;

    state = const AsyncLoading();
    state = AsyncData(await _loadOrders(filter: filter));
  }

  void setFilter(CraftsmanOrderFilter filter) {
    final current = state.asData?.value;
    if (current == null) return;

    current.maybeMap(
      loaded: (loaded) {
        state = AsyncData(loaded.copyWith(filter: filter));
      },
      orElse: () {},
    );
  }

  Future<void> acceptOrder(
    String orderId, {
    required double quotedPrice,
    String? craftsmanNotes,
  }) async {
    final cleanNote = craftsmanNotes?.trim();
    await _updateOrder(
      orderId,
      status: OrderStatus.accepted,
      quotedPrice: quotedPrice,
      craftsmanNotes: cleanNote != null && cleanNote.isNotEmpty
          ? cleanNote
          : null,
    );
  }

  Future<void> rejectOrder(String orderId, {String? reason}) async {
    final cleanReason = reason?.trim();
    await _updateOrder(
      orderId,
      status: OrderStatus.rejected,
      craftsmanNotes: cleanReason != null && cleanReason.isNotEmpty
          ? cleanReason
          : null,
    );
  }

  Future<void> startWork(String orderId, {String? craftsmanNotes}) async {
    await _updateOrder(
      orderId,
      status: OrderStatus.inProgress,
      craftsmanNotes: craftsmanNotes,
    );
  }

  Future<void> completeWork(
    String orderId, {
    required double finalPrice,
    String? craftsmanNotes,
  }) async {
    await _updateOrder(
      orderId,
      status: OrderStatus.completed,
      finalPrice: finalPrice,
      craftsmanNotes: craftsmanNotes,
      completionDate: DateTime.now(),
    );
  }

  Future<void> saveCraftsmanNote(
    String orderId, {
    required OrderStatus currentStatus,
    required String note,
  }) async {
    final cleanNote = note.trim();
    if (cleanNote.isEmpty) return;

    await _updateOrder(
      orderId,
      status: currentStatus,
      craftsmanNotes: cleanNote,
    );
  }

  Future<void> _updateOrder(
    String orderId, {
    required OrderStatus status,
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;

    final loadedState = current.maybeMap(
      loaded: (value) => value,
      orElse: () => null,
    );

    if (loadedState == null) return;

    state = AsyncData(loadedState.copyWith(isUpdating: true));

    final updateOrderStatus = ref.read(updateOrderStatusUseCaseProvider);
    final result = await updateOrderStatus.call(
      orderId,
      status,
      quotedPrice: quotedPrice,
      finalPrice: finalPrice,
      craftsmanNotes: craftsmanNotes,
      completionDate: completionDate,
    );

    result.fold(
      (failure) {
        state = AsyncData(CraftsmanOrderState.error(message: failure.message));
      },
      (updatedOrder) {
        final updatedOrders = loadedState.orders
            .map((order) => order.id == orderId ? updatedOrder : order)
            .toList();

        state = AsyncData(
          CraftsmanOrderState.loaded(
            orders: updatedOrders,
            craftsmanName: loadedState.craftsmanName,
            filter: loadedState.filter,
            isUpdating: false,
          ),
        );
      },
    );
  }

  Future<CraftsmanOrderState> _loadOrders({
    CraftsmanOrderFilter filter = CraftsmanOrderFilter.all,
  }) async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) {
      return const CraftsmanOrderState.error(
        message: 'يرجى تسجيل الدخول أولاً',
      );
    }

    try {
      final craftsmanProfile = await ref.watch(craftsmanProfileProvider.future);
      if (craftsmanProfile == null) {
        return const CraftsmanOrderState.error(
          message: 'تعذر العثور على ملف الحرفي',
        );
      }

      final getOrdersUseCase = ref.watch(getOrdersUseCaseProvider);
      final result = await getOrdersUseCase.call(
        craftsmanProfile.id,
        UserRole.craftsman,
      );

      return result.fold(
        (failure) => CraftsmanOrderState.error(message: failure.message),
        (orders) => CraftsmanOrderState.loaded(
          orders: _sortOrders(orders),
          craftsmanName: user.fullName ?? 'الحرفي',
          filter: filter,
        ),
      );
    } catch (error) {
      return CraftsmanOrderState.error(message: error.toString());
    }
  }

  List<OrderEntity> _sortOrders(List<OrderEntity> orders) {
    final copy = [...orders];
    copy.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return copy;
  }
}
