import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: _getBackgroundColor(status),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        _getStatusText(status),
        style: TextStyle(
          color: _getTextColor(status),
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getBackgroundColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.secondaryLight;
      case OrderStatus.accepted:
        return AppColors.primaryLight;
      case OrderStatus.rejected:
        return AppColors.surfaceVariant;
      case OrderStatus.inProgress:
        return const Color(0xFFFFF3E0);
      case OrderStatus.completed:
        return AppColors.successLight;
      case OrderStatus.cancelled:
        return AppColors.dangerLight;
    }
  }

  Color _getTextColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.secondary;
      case OrderStatus.accepted:
        return AppColors.primary;
      case OrderStatus.rejected:
        return AppColors.textSecondary;
      case OrderStatus.inProgress:
        return const Color(0xFFE65100);
      case OrderStatus.completed:
        return AppColors.success;
      case OrderStatus.cancelled:
        return AppColors.danger;
    }
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'قيد الانتظار';
      case OrderStatus.accepted:
        return 'مقبول ✓';
      case OrderStatus.rejected:
        return 'مرفوض';
      case OrderStatus.inProgress:
        return 'جاري التنفيذ';
      case OrderStatus.completed:
        return 'مكتمل ✓';
      case OrderStatus.cancelled:
        return 'ملغي';
    }
  }
}
