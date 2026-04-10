import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:harafi/core/enums/status_enums.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'الإشعارات',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.surface,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'تحديد الكل كمقروء',
              style: TextStyle(
                color: AppTheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: notifsAsync.when(
        data: (notifications) {
          if (notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64.r, color: AppTheme.textHint),
                  SizedBox(height: 16.h),
                  Text(
                    'لا يوجد المزيد من الإشعارات السابقة',
                    style: TextStyle(color: AppTheme.textHint),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            itemCount: notifications.length,
            separatorBuilder: (context, index) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              final notif = notifications[index];
              return Container(
                decoration: BoxDecoration(
                  color: notif.isRead
                      ? AppTheme.surface
                      : AppTheme.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: notif.isRead
                        ? AppTheme.border
                        : AppTheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                padding: EdgeInsets.all(16.r),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                      child: Icon(
                        _getIcon(notif.type),
                        color: AppTheme.primary,
                        size: 20.r,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                notif.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                DateFormat(
                                  'MM-dd HH:mm',
                                ).format(notif.createdAt),
                                style: TextStyle(
                                  color: AppTheme.primary,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            notif.message,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('خطأ في تحميل الإشعارات')),
      ),
    );
  }

  IconData _getIcon(NotificationType type) {
    if (type == NotificationType.orderUpdate) return Icons.receipt_long;
    if (type == NotificationType.newRequest) return Icons.notifications_active;
    if (type == NotificationType.newReview) return Icons.star_rounded;
    return Icons.info_outline;
  }
}
