import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';

class OrderProgressTracker extends StatelessWidget {
  const OrderProgressTracker({
    super.key,
    required this.status,
  });

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.cancelled) {
      return Row(
        children: [
          _statusX(),
          SizedBox(width: 8.w),
          Text(
            'تم الإلغاء',
            style: TextStyle(
              color: AppColors.danger,
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
    }

    if (status == OrderStatus.rejected) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _filledDot(AppColors.primary),
              _line(false, AppColors.primary),
              _statusX(),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              SizedBox(width: 2.w),
              Text(
                'أُرسل',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 58.w),
              Text(
                'مرفوض',
                style: TextStyle(
                  color: AppColors.danger,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      );
    }

    final labels = const ['أُرسل', 'قُبل', 'جارٍ', 'مكتمل'];
    final index = _currentIndex(status);
    final doneColor = status == OrderStatus.completed
        ? AppColors.success
        : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (step) {
            final isDone = step <= index;
            final isCurrent = step == index && status != OrderStatus.completed;

            return Expanded(
              child: Row(
                children: [
                  if (isCurrent)
                    _currentDot(doneColor)
                  else if (isDone)
                    _filledDot(doneColor)
                  else
                    _emptyDot(),
                  if (step != 3) _line(isDone && step < index, doneColor),
                ],
              ),
            );
          }),
        ),
        SizedBox(height: 8.h),
        Row(
          children: List.generate(4, (step) {
            final isDone = step <= index;
            final color = isDone ? AppColors.textSecondary : AppColors.textHint;
            return Expanded(
              child: Text(
                labels[step],
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: color,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  int _currentIndex(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 0;
      case OrderStatus.accepted:
        return 1;
      case OrderStatus.inProgress:
        return 2;
      case OrderStatus.completed:
        return 3;
      case OrderStatus.rejected:
      case OrderStatus.cancelled:
        return 0;
    }
  }

  Widget _filledDot(Color color) {
    return Container(
      width: 10.r,
      height: 10.r,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _currentDot(Color color) {
    return Container(
      width: 14.r,
      height: 14.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.35), width: 2.w),
      ),
      child: Container(
        width: 8.r,
        height: 8.r,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  Widget _emptyDot() {
    return Container(
      width: 10.r,
      height: 10.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 1.4.w),
      ),
    );
  }

  Widget _line(bool isDone, Color doneColor) {
    return Expanded(
      child: Container(
        height: 2.h,
        margin: EdgeInsets.symmetric(horizontal: 4.w),
        color: isDone ? doneColor : AppColors.border,
      ),
    );
  }

  Widget _statusX() {
    return Container(
      width: 14.r,
      height: 14.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.dangerLight,
        shape: BoxShape.circle,
      ),
      child: Text(
        '✗',
        style: TextStyle(
          color: AppColors.danger,
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}
