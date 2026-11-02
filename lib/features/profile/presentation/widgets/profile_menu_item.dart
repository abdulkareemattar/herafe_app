import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:harafi/core/theme/app_theme.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final int? badgeCount;
  final bool showDivider;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.badgeCount,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final hasBadge = (badgeCount ?? 0) > 0;

    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 20.r),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                if (hasBadge)
                  Container(
                    constraints: BoxConstraints(minWidth: 20.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.danger,
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                    child: Text(
                      '${badgeCount ?? 0}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.surface,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                if (hasBadge) SizedBox(width: 8.w),
                Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 14.r,
                  color: AppColors.textHint,
                ),
              ],
            ),
          ),
          if (showDivider)
            Divider(
              color: AppColors.border,
              height: 0.5.h,
              thickness: 0.5.h,
              indent: 14.w,
              endIndent: 14.w,
            ),
        ],
      ),
    );
  }
}
