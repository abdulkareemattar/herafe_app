import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AppTextField<T> extends StatelessWidget {
  final String formControlName;
  final String label;
  final String? hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;
  final Map<String, String Function(Object)>? validationMessages;
  final void Function(FormControl<T>)? onChanged;

  const AppTextField({
    super.key,
    required this.formControlName,
    required this.label,
    this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.validationMessages,
    this.onChanged,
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
        ReactiveTextField<T>(
          formControlName: formControlName,
          obscureText: isPassword,
          keyboardType: keyboardType,
          maxLines: maxLines,
          validationMessages: validationMessages,
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            // Uses global InputDecorationTheme defined in app_theme.dart
          ),
        ),
      ],
    );
  }
}
