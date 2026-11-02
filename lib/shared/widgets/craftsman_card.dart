import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/craftsmen/domain/entities/craftsman_summary_entity.dart';

enum CraftsmanCardMode { list, grid }

class CraftsmanCard extends StatelessWidget {
  final CraftsmanSummaryEntity craftsman;
  final VoidCallback onTap;
  final CraftsmanCardMode mode;

  const CraftsmanCard({
    super.key,
    required this.craftsman,
    required this.onTap,
    this.mode = CraftsmanCardMode.list,
  });

  @override
  Widget build(BuildContext context) {
    if (mode == CraftsmanCardMode.grid) {
      return _buildGridMode(context);
    }
    return _buildListMode(context);
  }

  Widget _buildGridMode(BuildContext context) {
    final city = craftsman.city.trim().isEmpty
        ? context.loc.unspecifiedCity
        : craftsman.city.trim();
    final craftLabel = (craftsman.craftName?.trim().isNotEmpty ?? false)
        ? craftsman.craftName!.trim()
        : context.loc.craftsman;
    final hasExperience = (craftsman.yearsExp ?? 0) > 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppTheme.border.withValues(alpha: 0.45)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (craftsman.isVerified)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          color: AppTheme.primary,
                          size: 12.r,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          'موثق',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                const Spacer(),
                Container(
                  width: 8.r,
                  height: 8.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: craftsman.isAvailable
                        ? const Color(0xFF16A34A)
                        : AppTheme.textHint,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  craftsman.isAvailable
                      ? context.loc.availableNow
                      : context.loc.profileAvailabilityUnavailable,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: craftsman.isAvailable
                        ? const Color(0xFF15803D)
                        : AppTheme.textHint,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 33.r,
                    backgroundColor: AppTheme.background,
                    backgroundImage: craftsman.avatarUrl.isValidSupabaseUrl
                        ? NetworkImage(craftsman.avatarUrl!)
                        : null,
                    child: !craftsman.avatarUrl.isValidSupabaseUrl
                        ? Icon(
                            Icons.person_rounded,
                            color: AppTheme.textSecondary,
                            size: 32.r,
                          )
                        : null,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              craftsman.fullName,
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 6.h),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                _GridInfoPill(
                  icon: Icons.work_outline_rounded,
                  label: craftLabel,
                ),
                _GridInfoPill(icon: Icons.location_on_outlined, label: city),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star_rounded, color: Colors.amber, size: 16.r),
                SizedBox(width: 4.w),
                Text(
                  craftsman.avgRating.toStringAsFixed(1),
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  '(${craftsman.totalReviews})',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Divider(
              height: 14.h,
              color: AppTheme.border.withValues(alpha: 0.6),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${context.loc.priceStartsFrom}: ${_formatCompactNumber(craftsman.priceStarts)}',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                  ),
                ),
                if (hasExperience) ...[
                  SizedBox(width: 6.w),
                  Text(
                    '${craftsman.yearsExp} ${context.loc.yearsOfExperience}',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatCompactNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(1);
  }

  Widget _buildListMode(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 28.r,
                        backgroundImage: craftsman.avatarUrl.isValidSupabaseUrl
                            ? NetworkImage(craftsman.avatarUrl!)
                            : null,
                        child: !craftsman.avatarUrl.isValidSupabaseUrl
                            ? Icon(
                                Icons.person,
                                color: AppTheme.textHint,
                                size: 28.r,
                              )
                            : null,
                      ),
                      if (craftsman.isAvailable)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 14.r,
                            height: 14.r,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                craftsman.fullName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textPrimary,
                                    ),
                              ),
                            ),
                            if (craftsman.isVerified) ...[
                              SizedBox(width: 4.w),
                              Icon(
                                Icons.verified,
                                color: Colors.amber,
                                size: 16.r,
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Wrap(
                          spacing: 4.w,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Icon(
                              Icons.location_on,
                              color: AppTheme.textHint,
                              size: 14.r,
                            ),
                            Text(
                              craftsman.city,
                              style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 12.sp,
                              ),
                            ),
                            Text(
                              '|',
                              style: TextStyle(color: AppTheme.textHint),
                            ),
                            Icon(
                              Icons.work,
                              color: AppTheme.textHint,
                              size: 14.r,
                            ),
                            Text(
                              craftsman.craftName ?? 'غير محدد',
                              style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 16.r,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          craftsman.avgRating.toStringAsFixed(1),
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Divider(height: 1, color: AppTheme.border),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'تبدأ من ${craftsman.priceStarts} درهم',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${craftsman.totalReviews} تقييم',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GridInfoPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _GridInfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppTheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.r, color: AppTheme.primary),
          SizedBox(width: 4.w),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 70.w),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall?.copyWith(
                color: AppTheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
