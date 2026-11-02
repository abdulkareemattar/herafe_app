import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../../core/enums/app_routes_enums.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_dashboard_provider.dart';
import 'package:harafi/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';

class CraftsmanHomeScreen extends ConsumerWidget {
  const CraftsmanHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final ordersAsync = ref.watch(ordersProvider);
    final craftsmanProfileAsync = ref.watch(craftsmanProfileProvider);

    final String userName = authState.maybeWhen(
      authenticated: (user, _) => user.fullName ?? '',
      orElse: () => '',
    );

    return Scaffold(
      
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, ref, userName, craftsmanProfileAsync),
              SizedBox(height: 20.h),
              _buildVerificationBanner(context, craftsmanProfileAsync),
              SizedBox(height: 20.h),
              _buildAvailabilityContainer(context, ref, craftsmanProfileAsync),
              SizedBox(height: 24.h),
              _buildStatistics(ordersAsync, context),
              SizedBox(height: 24.h),
              Text(
                'طلبات تحتاج ردك',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(height: 16.h),
              _buildOrdersList(ordersAsync, context, ref),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    String userName,
    AsyncValue craftsmanProfileAsync,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(child: Text('👋', style: TextStyle(fontSize: 18.sp))),
                  SizedBox(width: 4.w),
                  Flexible(
                    child: Text(
                      'مرحبا، $userName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              craftsmanProfileAsync.when(
                data: (profile) => Text(
                  profile?.craftName ?? 'حرفي',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                loading: () => SizedBox(
                  width: 50.w,
                  height: 10.h,
                  child: const LinearProgressIndicator(),
                ),
                error: (err, stack) => const SizedBox(),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppTheme.border),
              ),
              child: IconButton(
                icon: Icon(
                  Icons.menu_rounded,
                  color: AppTheme.textPrimary,
                  size: 24.w,
                ),
                onPressed: () {},
                padding: EdgeInsets.all(8.w),
                constraints: const BoxConstraints(),
              ),
            ),
            SizedBox(width: 12.w),
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.notifications_none_rounded,
                      color: AppTheme.textPrimary,
                      size: 24.w,
                    ),
                    onPressed: () => context.push(AppRoutes.notifications.path),
                    padding: EdgeInsets.all(8.w),
                    constraints: const BoxConstraints(),
                  ),
                ),
                Consumer(
                  builder: (context, ref, child) {
                    final notifsAsync = ref.watch(notificationsProvider);
                    final unreadCount = notifsAsync.maybeWhen(
                      data: (notifications) =>
                          notifications.where((n) => !n.isRead).length,
                      orElse: () => 0,
                    );
                    if (unreadCount == 0) return const SizedBox.shrink();
                    return Positioned(
                      right: 4.w,
                      top: 4.w,
                      child: Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: const BoxDecoration(
                          color: AppTheme.error,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          unreadCount > 9 ? '+9' : unreadCount.toString(),
                          style: TextStyle(
                            color: AppTheme.surface,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            height: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVerificationBanner(
    BuildContext context,
    AsyncValue profileAsync,
  ) {
    return profileAsync.when(
      data: (profile) {
        if (profile == null) return const SizedBox.shrink();

        if (profile.verificationStatus == VerificationStatus.verified) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.green.withValues(alpha: 0.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Text(
                      'حسابك موثق ومفعل',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.verified_rounded,
                      color: Colors.green[800],
                      size: 20.w,
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        // Pending or Unverified
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF9E6),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: const Color(0xFFFFD466).withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.arrow_back_ios_new_rounded,
                color: const Color(0xFFB38600),
                size: 16.w,
              ),
              Row(
                children: [
                  Text(
                    'حسابك قيد التوثيق',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFB38600),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.hourglass_empty_rounded,
                    color: const Color(0xFFB38600),
                    size: 20.w,
                  ),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => LoadingListWidget(itemCount: 1, height: 60.h),
      error: (err, stack) => const SizedBox.shrink(),
    );
  }

  Widget _buildAvailabilityContainer(
    BuildContext context,
    WidgetRef ref,
    AsyncValue profileAsync,
  ) {
    return profileAsync.when(
      data: (profile) {
        if (profile == null) return const SizedBox.shrink();
        final isAvailable = profile.isAvailable;

        return Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: isAvailable ? AppTheme.primary : AppTheme.surface,
            borderRadius: BorderRadius.circular(20.r),
            border: !isAvailable ? Border.all(color: AppTheme.border) : null,
            boxShadow: isAvailable
                ? [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Switch(
                value: isAvailable,
                onChanged: (val) async {
                  await ref
                      .read(craftsmanProfileProvider.notifier)
                      .toggleAvailability(val);
                  ref.invalidate(craftsmanProfileDashboardProvider);
                },
                activeTrackColor: Colors.white24,
                activeThumbColor: AppTheme.surface,
                inactiveTrackColor: Colors.black12,
                inactiveThumbColor: AppTheme.textSecondary,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    isAvailable ? 'أنت متاح الآن' : 'غير متاح للطلبات',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: isAvailable
                          ? AppTheme.surface
                          : AppTheme.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    isAvailable
                        ? 'يمكنك استقبال طلبات جديدة'
                        : 'لن تظهر للعملاء الآن',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isAvailable
                          ? AppTheme.surface.withValues(alpha: 0.8)
                          : AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => LoadingListWidget(itemCount: 1, height: 80.h),
      error: (err, stack) => const SizedBox.shrink(),
    );
  }

  Widget _buildStatistics(AsyncValue ordersAsync, BuildContext context) {
    return ordersAsync.when(
      data: (orders) {
        final completed = orders
            .where((o) => o.status == OrderStatus.completed)
            .length;
        final total = orders.length;

        final displayTotal = total;
        final displayCompleted = completed;

        return Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 24.w,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      displayCompleted.toString(),
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'طلبات مكتملة',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.layers_rounded,
                        color: AppTheme.primary,
                        size: 24.w,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      displayTotal.toString(),
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'إجمالي الطلبات',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
      loading: () => LoadingListWidget(itemCount: 1, height: 120.h),
      error: (err, stack) => const SizedBox(),
    );
  }

  Widget _buildOrdersList(
    AsyncValue ordersAsync,
    BuildContext context,
    WidgetRef ref,
  ) {
    return ordersAsync.when(
      data: (orders) {
        final pending = orders
            .where((o) => o.status == OrderStatus.pending)
            .toList();

        if (pending.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: Text(
                'لا توجد طلبات معلقة حالياً',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppTheme.textSecondary,
                ),
              ),
            ),
          );
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: pending.length,
          separatorBuilder: (context, index) => SizedBox(height: 16.h),
          itemBuilder: (context, index) {
            final order = pending[index];
            return _buildOrderCard(order, context, ref);
          },
        );
      },
      loading: () => LoadingListWidget(itemCount: 3, height: 180.h),
      error: (e, trace) => Center(
        child: Text(
          'خطأ في تحميل الطلبات',
          style: TextStyle(color: AppTheme.error, fontSize: 14.sp),
        ),
      ),
    );
  }

  Widget _buildOrderCard(dynamic order, BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppTheme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    order.customerName ?? 'عميل',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${order.createdAt.year}/${order.createdAt.month}/${order.createdAt.day}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 12.w),
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                child: Icon(Icons.person, color: AppTheme.primary, size: 20.w),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            order.title ?? order.description,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textPrimary,
              height: 1.5,
            ),
            textAlign: TextAlign.right,
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'المدينة (غير محدد)',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppTheme.textSecondary,
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.location_on_outlined,
                color: AppTheme.textSecondary,
                size: 16.w,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ref
                        .read(ordersProvider.notifier)
                        .updateOrderStatus(order.id, OrderStatus.rejected);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    side: const BorderSide(color: AppTheme.error),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'رفض',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.error,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    ref
                        .read(ordersProvider.notifier)
                        .updateOrderStatus(order.id, OrderStatus.accepted);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'قبول الطلب',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.surface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
