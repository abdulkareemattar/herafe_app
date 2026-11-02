import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/craftsmen/domain/entities/portfolio_item_entity.dart';

class PortfolioGrid extends StatelessWidget {
  final String title;
  final String addLabel;
  final String viewAllLabel;
  final String emptyLabel;
  final List<PortfolioItemEntity> items;
  final VoidCallback onAdd;
  final VoidCallback onViewAll;
  final ValueChanged<PortfolioItemEntity> onTapItem;

  const PortfolioGrid({
    super.key,
    required this.title,
    required this.addLabel,
    required this.viewAllLabel,
    required this.emptyLabel,
    required this.items,
    required this.onAdd,
    required this.onViewAll,
    required this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    final previewItems = items.take(3).toList();
    final remainingCount = items.length - previewItems.length;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onAdd,
                icon: Icon(Icons.add, size: 16.r, color: AppColors.primary),
                label: Text(
                  addLabel,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          if (items.isEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                emptyLabel,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Cairo',
                ),
              ),
            )
          else
            SizedBox(
              height: 84.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: previewItems.length + (remainingCount > 0 ? 1 : 0),
                separatorBuilder: (_, _) => SizedBox(width: 10.w),
                itemBuilder: (context, index) {
                  if (index >= previewItems.length) {
                    return _ViewAllCard(
                      remainingCount: remainingCount,
                      viewAllLabel: viewAllLabel,
                      onTap: onViewAll,
                    );
                  }

                  final item = previewItems[index];
                  return GestureDetector(
                    onTap: () => onTapItem(item),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: SizedBox(
                        width: 84.w,
                        height: 84.h,
                        child: CachedNetworkImage(
                          imageUrl: item.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (_, _) => Container(
                            color: AppColors.surfaceVariant,
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.image_outlined,
                              color: AppColors.textHint,
                              size: 20.r,
                            ),
                          ),
                          errorWidget: (_, _, _) => Container(
                            color: AppColors.surfaceVariant,
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: AppColors.textHint,
                              size: 20.r,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _ViewAllCard extends StatelessWidget {
  final int remainingCount;
  final String viewAllLabel;
  final VoidCallback onTap;

  const _ViewAllCard({
    required this.remainingCount,
    required this.viewAllLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 84.w,
        height: 84.h,
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '+$remainingCount',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              viewAllLabel,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
