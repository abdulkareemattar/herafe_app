import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:harafi/core/theme/app_theme.dart';

class AvailabilitySwitch extends StatelessWidget {
  final bool isAvailable;
  final bool isLoading;
  final String availableText;
  final String unavailableText;
  final String availableHint;
  final String unavailableHint;
  final ValueChanged<bool> onChanged;

  const AvailabilitySwitch({
    super.key,
    required this.isAvailable,
    required this.isLoading,
    required this.availableText,
    required this.unavailableText,
    required this.availableHint,
    required this.unavailableHint,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = isAvailable ? AppColors.success : AppColors.danger;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 10.w,
            height: 10.h,
            decoration: BoxDecoration(
              color: activeColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAvailable ? availableText : unavailableText,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  isAvailable ? availableHint : unavailableHint,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          if (isLoading)
            SizedBox(
              width: 18.w,
              height: 18.h,
              child: CircularProgressIndicator(
                strokeWidth: 2.w,
                color: AppColors.primary,
              ),
            )
          else
            Transform.scale(
              scale: 0.85,
              child: Switch(
                value: isAvailable,
                activeThumbColor: AppColors.success,
                inactiveThumbColor: AppColors.danger,
                inactiveTrackColor: AppColors.dangerLight,
                onChanged: onChanged,
              ),
            ),
        ],
      ),
    );
  }
}
