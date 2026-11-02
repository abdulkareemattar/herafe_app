import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_filter_provider.dart';

class OrderFilterChipWidget extends ConsumerWidget {
  final String label;
  final OrderFilterType currentType;
  final OrderFilterType selectedType;

  const OrderFilterChipWidget({
    super.key,
    required this.label,
    required this.currentType,
    required this.selectedType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = currentType == selectedType;
    return GestureDetector(
      onTap: () =>
          ref.read(ordersFilterProvider.notifier).setFilter(currentType),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF59E0B) : const Color(0xFFE8EAF6),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
