import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppSnackBarVariant { success, error, info, warning }

class AppSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    AppSnackBarVariant variant = AppSnackBarVariant.info,
  }) {
    Color backgroundColor;
    IconData icon;

    switch (variant) {
      case AppSnackBarVariant.success:
        backgroundColor = AppColors.success;
        icon = Icons.check_circle_outline_rounded;
        break;
      case AppSnackBarVariant.error:
        backgroundColor = AppColors.danger;
        icon = Icons.error_outline_rounded;
        break;
      case AppSnackBarVariant.warning:
        backgroundColor = AppColors.warning;
        icon = Icons.warning_amber_rounded;
        break;
      case AppSnackBarVariant.info:
        backgroundColor = AppColors.primary;
        icon = Icons.info_outline_rounded;
        break;
    }

    final snackBar = SnackBar(
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      margin: EdgeInsets.all(AppSpacing.md.r),
      content: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24.r),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(seconds: 4),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void showSuccess({
    required BuildContext context,
    required String message,
  }) => show(
    context: context,
    message: message,
    variant: AppSnackBarVariant.success,
  );

  static void showError({
    required BuildContext context,
    required String message,
  }) => show(
    context: context,
    message: message,
    variant: AppSnackBarVariant.error,
  );

  static void showWarning({
    required BuildContext context,
    required String message,
  }) => show(
    context: context,
    message: message,
    variant: AppSnackBarVariant.warning,
  );

  static void showInfo({
    required BuildContext context,
    required String message,
  }) => show(
    context: context,
    message: message,
    variant: AppSnackBarVariant.info,
  );
}
