import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';

class OrderActionButtons extends StatelessWidget {
  const OrderActionButtons({
    super.key,
    required this.status,
    required this.isUpdating,
    required this.onSubmitOffer,
    required this.onReject,
    required this.onCompleteWork,
  });

  final OrderStatus status;
  final bool isUpdating;
  final VoidCallback onSubmitOffer;
  final VoidCallback onReject;
  final VoidCallback onCompleteWork;

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.pending) {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isUpdating ? null : onReject,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.danger, width: 1.2.w),
                foregroundColor: AppColors.danger,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
              child: Text(
                '✗ رفض',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: isUpdating ? null : onSubmitOffer,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
              child: Text(
                '✓ إرسال العرض',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (status == OrderStatus.accepted) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.secondaryLight,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              'تم إرسال العرض. بانتظار موافقة العميل قبل بدء التنفيذ',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          SizedBox(height: 8.h),
          OutlinedButton(
            onPressed: isUpdating ? null : onSubmitOffer,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.primary, width: 1.2.w),
              foregroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999.r),
              ),
            ),
            child: Text(
              'تعديل العرض',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      );
    }

    if (status == OrderStatus.inProgress) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isUpdating ? null : onCompleteWork,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            foregroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999.r),
            ),
          ),
          child: Text(
            '✅ إنهاء العمل',
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
