import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_filter_provider.dart';
import 'package:harafi/core/enums/user_role_enums.dart' as role_enums;
import 'package:harafi/core/enums/status_enums.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(ordersFilterProvider);
    final ordersAsync = ref.watch(ordersProvider);
    final user = ref.watch(authProvider).whenOrNull(authenticated: (u, _) => u);

    final isCraftsman = user?.role == role_enums.UserRole.craftsman;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'طلباتي',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: AppTheme.textPrimary,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Row(
              children: [
                _buildFilterChip(context, ref, 'الكل', filter == 'الكل'),
                SizedBox(width: 8.w),
                _buildFilterChip(context, ref, 'نشطة', filter == 'نشطة'),
                SizedBox(width: 8.w),
                _buildFilterChip(context, ref, 'مكتملة', filter == 'مكتملة'),
                SizedBox(width: 8.w),
                _buildFilterChip(context, ref, 'ملغية', filter == 'ملغية'),
              ],
            ),
          ),

          Expanded(
            child: ordersAsync.when(
              data: (orders) {
                // Filter logic
                List<OrderEntity> filteredList = orders;
                if (filter == 'نشطة') {
                  filteredList = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.accepted ||
                            o.status == OrderStatus.inProgress ||
                            o.status == OrderStatus.completed,
                      )
                      .toList();
                } else if (filter == 'مكتملة') {
                  filteredList = orders
                      .where((o) => o.status == OrderStatus.completed)
                      .toList();
                } else if (filter == 'ملغية') {
                  filteredList = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.cancelled ||
                            o.status == OrderStatus.rejected,
                      )
                      .toList();
                }

                if (filteredList.isEmpty) {
                  return Center(
                    child: Text(
                      'لا توجد طلبات هنا',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 8.h,
                  ),
                  itemCount: filteredList.length,
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    return _buildOrderCard(
                      context,
                      filteredList[index],
                      isCraftsman,
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) =>
                  Center(child: Text('حدث خطأ في تحميل الطلبات')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    WidgetRef ref,
    String label,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => ref.read(ordersFilterProvider.notifier).setFilter(label),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.surface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppTheme.surface : AppTheme.textSecondary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(
    BuildContext context,
    OrderEntity order,
    bool isCraftsman,
  ) {
    final counterpartName = isCraftsman
        ? (order.customerName ?? 'عميل')
        : (order.craftsmanName ?? 'حرفي');
    final counterpartAvatar = isCraftsman
        ? order.customerAvatarUrl
        : order.craftsmanAvatarUrl;

    // Status text mapping
    String statusText = 'قيد التنفيذ';
    Color statusColor = AppTheme.secondary;

    switch (order.status) {
      case OrderStatus.pending:
        statusText = 'بانتظار الموافقة';
        statusColor = Colors.orange;
        break;
      case OrderStatus.accepted:
        statusText = 'تم القبول';
        statusColor = AppTheme.primary;
        break;
      case OrderStatus.inProgress:
        statusText = 'قيد التنفيذ';
        statusColor = AppTheme.secondary;
        break;
      case OrderStatus.completed:
        statusText = 'مكتمل';
        statusColor = AppTheme.success;
        break;
      case OrderStatus.cancelled:
        statusText = 'ملغى';
        statusColor = AppTheme.danger;
        break;
      case OrderStatus.rejected:
        statusText = 'مرفوض';
        statusColor = AppTheme.danger;
        break;
    }

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundImage: counterpartAvatar != null
                        ? NetworkImage(counterpartAvatar)
                        : null,
                    child: counterpartAvatar == null
                        ? Icon(Icons.person)
                        : null,
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    counterpartName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            order.title ?? 'طلب خدمة',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            order.description,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 12.sp),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Row(
                  children: [
                    Text(
                      'تفاصيل الطلب',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 14.r,
                      color: AppTheme.primary,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 14.r,
                    color: AppTheme.textHint,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    order.createdAt.toLocal().toString().split(' ')[0],
                    style: TextStyle(color: AppTheme.textHint, fontSize: 12.sp),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

