import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:harafi/core/theme/app_theme.dart';

class ProfileStatsCard extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;
  final Widget? trailing;
  final String? subtitle;
  final double? width;

  const ProfileStatsCard({
    super.key,
    required this.value,
    required this.label,
    this.valueColor,
    this.trailing,
    this.subtitle,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (trailing != null)
            Align(alignment: AlignmentDirectional.centerEnd, child: trailing),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: valueColor ?? AppColors.primary,
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
              height: 1.1,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Cairo',
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: 4.h),
            Text(
              subtitle!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textHint,
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ],
      ),
    );

    return card;
  }
}
