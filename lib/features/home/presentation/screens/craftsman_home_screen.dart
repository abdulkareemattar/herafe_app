import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/enums/status_enums.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';

class CraftsmanHomeScreen extends ConsumerWidget {
  const CraftsmanHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final ordersState = ref.watch(ordersProvider);

    final userName = authState.maybeWhen(
      authenticated: (user, _) => user.fullName ?? 'حرفي',
      orElse: () => 'حرفي',
    );

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'لوحة تحكم الحرفي $userName',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: AppTheme.textSecondary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.logout_rounded, color: AppTheme.primary),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome & Status
              Row(
                children: [
                  CircleAvatar(
                    radius: 30.r,
                    backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.engineering,
                      color: AppTheme.primary,
                      size: 30.w,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'أهلاً بك، ',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'متاح لاستقبال الطلبات',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              // Dynamic Data depending on orders state
              ordersState.when(
                data: (orders) {
                  final completedOrders = orders
                      .where((o) => o.status == OrderStatus.completed)
                      .toList();
                  final pendingOrders = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.pending ||
                            o.status == OrderStatus.inProgress ||
                            o.status == OrderStatus.accepted,
                      )
                      .toList();
                  // final earnings = completedOrders.fold<double>(
                  //   0,
                  //   (sum, o) => sum + (o.finalPrice ?? o.quotedPrice ?? 0),
                  // );

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Statistics Cards
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              title: 'الطلبات المنجزة',
                              value: completedOrders.length.toString(),
                              icon: Icons.check_circle_outline,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: _buildStatCard(
                              title: 'الطلبات الجارية',
                              value: pendingOrders.length.toString(),
                              icon: Icons.pending_actions,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              title: 'التقييم',
                              value: '-', // Needs Review Data
                              icon: Icons.star_border,
                              color: Colors.amber,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: _buildStatCard(
                              title: 'الأرباح',
                              value: ' ر.س',
                              icon: Icons.account_balance_wallet_outlined,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),

                      Text(
                        'أحدث الطلبات المعلقة',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // List of Requests
                      pendingOrders.isEmpty
                          ? Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 32.h),
                                child: Text(
                                  'لا توجد طلبات جارية حالياً',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: pendingOrders.length,
                              itemBuilder: (context, index) {
                                final order = pendingOrders[index];
                                return Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  padding: EdgeInsets.all(16.w),
                                  decoration: BoxDecoration(
                                    color: AppTheme.surface,
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(color: AppTheme.border),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(12.w),
                                        decoration: BoxDecoration(
                                          color: AppTheme.background,
                                          borderRadius: BorderRadius.circular(
                                            12.r,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.build_circle_outlined,
                                          color: AppTheme.primary,
                                        ),
                                      ),
                                      SizedBox(width: 16.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              order.title ?? order.description,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.bold,
                                                color: AppTheme.textPrimary,
                                              ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Text(
                                              'تاريخ الطلب: ',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: AppTheme.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.chevron_right,
                                        color: AppTheme.textSecondary,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ],
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(
                  child: Text(
                    'حدث خطأ في تحميل الطلبات: ',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16.r),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24.w),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
