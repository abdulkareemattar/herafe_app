import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:intl/intl.dart';
import 'package:harafi/core/enums/status_enums.dart';

import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';

class OrderCard extends StatelessWidget {
  final OrderEntity order;
  final bool isCraftsman;

  const OrderCard({super.key, required this.order, required this.isCraftsman});

  @override
  Widget build(BuildContext context) {
    final counterpartName = isCraftsman
        ? (order.customerName ?? context.loc.customerRole)
        : (order.craftsmanName ?? context.loc.craftsmanRole);
    final counterpartAvatar = isCraftsman
        ? order.customerAvatarUrl
        : order.craftsmanAvatarUrl;

    final statusText = order.status.label(context);
    final statusColor = order.status.color;

    final dateStr = DateFormat('dd MMMM، yyyy', 'ar').format(order.createdAt);

    return InkWell(
      onTap: () {
        context.push(
          (isCraftsman
                  ? AppRoutes.craftsmanOrderDetails.path
                  : AppRoutes.orderDetails.path)
              .replaceFirst(':id', order.id),
          extra: order,
        );
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar (Leading/Right in RTL)
                Container(
                  width: 50.r,
                  height: 50.r,
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(12.r),
                    image: counterpartAvatar.isValidSupabaseUrl
                        ? DecorationImage(
                            image: NetworkImage(counterpartAvatar!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: !counterpartAvatar.isValidSupabaseUrl
                      ? Icon(
                          Icons.person,
                          color: AppTheme.textHint.withValues(alpha: 0.5),
                          size: 28.r,
                        )
                      : null,
                ),
                SizedBox(width: 12.w),
                // Texts (Middle)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        counterpartName,
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15.sp,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        order.title ?? context.loc.serviceRequest,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        order.description,
                        style: TextStyle(
                          color: AppTheme.textHint,
                          fontSize: 12.sp,
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                // Status Chip (Trailing/Left in RTL)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            // Bottom Action Row
            Row(
              children: [
                // Date at the start (right visually in RTL)
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 14.r,
                      color: AppTheme.textHint,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      dateStr,
                      style: TextStyle(
                        color: AppTheme.textHint,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Action at the end (left visually in RTL)
                if (order.status == OrderStatus.completed && !isCraftsman) ...[
                  // Finished Buttons
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        AppRoutes.addReview.name,
                        pathParameters: {'id': order.craftsmanId},
                        extra: {
                          'craftsmanId': order.craftsmanId,
                          'craftsmanName': order.craftsmanName,
                          'craftName': order.title ?? 'طلب خدمة',
                          'avatarUrl': order.craftsmanAvatarUrl,
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.border),
                        borderRadius: BorderRadius.circular(8.r),
                        color: Colors.white,
                      ),
                      child: Text(
                        context.loc.rateCraftsmanTitle,
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        AppRoutes.newOrder.name,
                        extra: order.craftsmanId,
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        'طلب مجددا',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  // Details Button
                  Row(
                    children: [
                      Text(
                        context.loc.orderDetailsBtn,
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 12.r,
                        color: AppTheme.primary,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
