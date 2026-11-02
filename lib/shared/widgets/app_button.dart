import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';

// Defines the style variant of the button
enum AppButtonVariant { primary, secondary, danger, outlined, text }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final double? width;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.width,
    this.icon,
    this.isSecondary = false,
  });

  // Legacy support for `isSecondary`
  final bool isSecondary;

  @override
  Widget build(BuildContext context) {
    // Determine background color based on variant
    Color getBackgroundColor() {
      if (isSecondary) return Colors.transparent;
      switch (variant) {
        case AppButtonVariant.primary:
          return AppColors.primary;
        case AppButtonVariant.danger:
          return AppColors.danger;
        case AppButtonVariant.secondary:
        case AppButtonVariant.outlined:
        case AppButtonVariant.text:
          return Colors.transparent;
      }
    }

    // Determine foreground (text/icon) color based on variant
    Color getForegroundColor() {
      if (isSecondary) return AppColors.primary;
      switch (variant) {
        case AppButtonVariant.primary:
        case AppButtonVariant.danger:
          return AppColors.surface; // White text on solid background
        case AppButtonVariant.secondary:
        case AppButtonVariant.outlined:
        case AppButtonVariant.text:
          return AppColors.primary;
      }
    }

    // Determine border for outlined variants
    BorderSide? getBorderSide() {
      if (isSecondary) {
        return const BorderSide(color: AppColors.primary, width: 2);
      }
      switch (variant) {
        case AppButtonVariant.secondary:
        case AppButtonVariant.outlined:
          return const BorderSide(color: AppColors.primary, width: 2);
        default:
          return BorderSide.none;
      }
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: 52.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: getBackgroundColor(),
          foregroundColor: getForegroundColor(),
          elevation: 0,
          shadowColor: Colors.transparent,
          side: getBorderSide(),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.round),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                height: 24.h,
                width: 24.h,
                child: CircularProgressIndicator(
                  color: getForegroundColor(),
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    icon!,
                    SizedBox(width: AppSpacing.sm.w),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
