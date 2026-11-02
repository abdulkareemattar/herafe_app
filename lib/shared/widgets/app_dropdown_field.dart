import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AppDropdownField<T> extends StatelessWidget {
  final String formControlName;
  final String label;
  final String? hint;
  final Widget? prefixIcon;
  final List<DropdownMenuItem<T>> items;
  final Map<String, String Function(Object)>? validationMessages;

  const AppDropdownField({
    super.key,
    required this.formControlName,
    required this.label,
    required this.items,
    this.hint,
    this.prefixIcon,
    this.validationMessages,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: AppSpacing.sm.h),
        ReactiveDropdownField<T>(
          formControlName: formControlName,
          items: items,
          validationMessages: validationMessages,
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textSecondary,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon,
            // Uses global InputDecorationTheme defined in app_theme.dart
          ),
        ),
      ],
    );
  }
}
