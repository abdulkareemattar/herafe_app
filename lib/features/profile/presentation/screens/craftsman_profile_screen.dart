import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_dashboard_provider.dart';
import 'package:harafi/features/profile/presentation/providers/customer_profile_dashboard_provider.dart';
import 'package:harafi/features/profile/presentation/screens/edit_craftsman_profile_screen.dart';
import 'package:harafi/features/profile/presentation/screens/manage_portfolio_screen.dart';
import 'package:harafi/features/profile/presentation/widgets/availability_switch.dart';
import 'package:harafi/features/profile/presentation/widgets/portfolio_grid.dart';
import 'package:harafi/features/profile/presentation/widgets/profile_menu_item.dart';
import 'package:harafi/features/profile/presentation/widgets/profile_stats_card.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';

class CraftsmanProfileScreen extends ConsumerWidget {
  const CraftsmanProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(craftsmanProfileDashboardProvider);
    final versionState = ref.watch(appVersionProvider);

    ref.listen(craftsmanProfileDashboardProvider, (previous, next) {
      final previousData = previous?.asData?.value;
      final nextData = next.asData?.value;
      if (nextData == null) return;

      if (previousData?.message != nextData.message &&
          nextData.message != CraftsmanProfileDashboardMessage.none) {
        AppSnackBar.show(
          context: context,
          message:
              nextData.message == CraftsmanProfileDashboardMessage.unknownError
              ? context.loc.errorLoadingData
              : context.loc.profileAvailabilityUpdated,
          variant:
              nextData.message == CraftsmanProfileDashboardMessage.unknownError
              ? AppSnackBarVariant.error
              : AppSnackBarVariant.success,
        );

        ref.read(craftsmanProfileDashboardProvider.notifier).clearMessage();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: profileState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => _CraftsmanErrorState(
          onRetry: () => ref
              .read(craftsmanProfileDashboardProvider.notifier)
              .refreshDashboard(),
        ),
        data: (profile) {
          final appVersion = versionState.asData?.value ?? '1.0.0';

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () => ref
                .read(craftsmanProfileDashboardProvider.notifier)
                .refreshDashboard(),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _CraftsmanHeader(
                  profile: profile.copyWith(
                    fullName: profile.fullName.trim().isEmpty
                        ? context.loc.craftsmanRole
                        : profile.fullName,
                  ),
                  onNotificationsTap: () =>
                      context.push(AppRoutes.notifications.path),
                  onAvailabilityChanged: (value) => ref
                      .read(craftsmanProfileDashboardProvider.notifier)
                      .toggleAvailability(value),
                ),
                SizedBox(height: 12.h),
                _CraftsmanStatsCards(profile: profile),
                SizedBox(height: 12.h),
                _CraftsmanWeeklyChart(profile: profile),
                SizedBox(height: 12.h),
                _ProjectedRevenueCard(profile: profile),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: PortfolioGrid(
                    title: context.loc.profilePortfolioTitle,
                    addLabel: context.loc.profileAddLabel,
                    viewAllLabel: context.loc.viewAll,
                    emptyLabel: context.loc.noPortfolioYet,
                    items: profile.portfolioItems,
                    onAdd: () => _openManagePortfolio(
                      context: context,
                      craftsmanId: profile.craftsmanProfileId,
                    ),
                    onViewAll: () => _openManagePortfolio(
                      context: context,
                      craftsmanId: profile.craftsmanProfileId,
                    ),
                    onTapItem: (_) => _openManagePortfolio(
                      context: context,
                      craftsmanId: profile.craftsmanProfileId,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        ProfileMenuItem(
                          icon: Icons.person_outline_rounded,
                          title: context.loc.profileMenuEditProfile,
                          onTap: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const EditCraftsmanProfileScreen(),
                              ),
                            );
                            ref
                                .read(
                                  craftsmanProfileDashboardProvider.notifier,
                                )
                                .refreshDashboard();
                          },
                        ),
                        ProfileMenuItem(
                          icon: Icons.image_outlined,
                          title: context.loc.profileMenuManagePortfolio,
                          onTap: () => _openManagePortfolio(
                            context: context,
                            craftsmanId: profile.craftsmanProfileId,
                          ),
                        ),
                        ProfileMenuItem(
                          icon: Icons.notifications_none_rounded,
                          title: context.loc.profileMenuNotifications,
                          badgeCount: profile.unreadNotificationsCount,
                          onTap: () =>
                              context.push(AppRoutes.notifications.path),
                        ),
                        ProfileMenuItem(
                          icon: Icons.analytics_outlined,
                          title: context.loc.profileMenuDetailedReports,
                          onTap: () =>
                              context.go(AppRoutes.craftsmanStats.path),
                        ),
                        ProfileMenuItem(
                          icon: Icons.star_border_rounded,
                          title: context.loc.profileMenuMyRatings,
                          onTap: () => AppSnackBar.showInfo(
                            context: context,
                            message: context.loc.profileComingSoon,
                          ),
                        ),
                        ProfileMenuItem(
                          icon: Icons.info_outline_rounded,
                          title: context.loc.profileMenuAboutApp,
                          showDivider: false,
                          onTap: () => _showAboutDialog(
                            context: context,
                            appVersion: appVersion,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: _CraftsmanLogoutButton(
                    onTap: () async {
                      final shouldLogout = await _showLogoutDialog(context);
                      if (shouldLogout != true) return;
                      await ref.read(authProvider.notifier).logout();
                    },
                  ),
                ),
                SizedBox(height: 18.h),
                _CraftsmanFooter(version: appVersion),
                SizedBox(height: 26.h),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<bool?> _showLogoutDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.loc.profileLogoutTitle),
          content: Text(context.loc.profileLogoutMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(context.loc.profileCancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                context.loc.profileConfirmLogout,
                style: const TextStyle(color: AppColors.danger),
              ),
            ),
          ],
        );
      },
    );
  }

  static void _showAboutDialog({
    required BuildContext context,
    required String appVersion,
  }) {
    showAboutDialog(
      context: context,
      applicationName: context.loc.appTitle,
      applicationVersion: appVersion,
      applicationLegalese: context.loc.profileCopyright,
    );
  }

  static Future<void> _openManagePortfolio({
    required BuildContext context,
    required String craftsmanId,
  }) {
    if (kDebugMode) {
      debugPrint('[PORTFOLIO_NAV] open_manage start craftsmanId=$craftsmanId');
    }

    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ManagePortfolioScreen(craftsmanId: craftsmanId),
      ),
    );
  }
}

class _CraftsmanHeader extends StatelessWidget {
  final CraftsmanProfileDashboardData profile;
  final VoidCallback onNotificationsTap;
  final ValueChanged<bool> onAvailabilityChanged;

  const _CraftsmanHeader({
    required this.profile,
    required this.onNotificationsTap,
    required this.onAvailabilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28.r)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 16.h),
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: onNotificationsTap,
                      icon: Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.surface,
                        size: 24.r,
                      ),
                    ),
                    if (profile.unreadNotificationsCount > 0)
                      Positioned(
                        top: 4.h,
                        right: 4.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.danger,
                            borderRadius: BorderRadius.circular(999.r),
                          ),
                          child: Text(
                            '${profile.unreadNotificationsCount}',
                            style: TextStyle(
                              color: AppColors.surface,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              _CraftsmanAvatar(
                fullName: profile.fullName,
                avatarUrl: profile.avatarUrl,
              ),
              SizedBox(height: 10.h),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8.w,
                runSpacing: 6.h,
                children: [
                  Text(
                    profile.fullName,
                    style: TextStyle(
                      color: AppColors.surface,
                      fontSize: 21.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  _VerificationBadge(status: profile.verificationStatus),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                profile.craftName.trim().isEmpty
                    ? context.loc.craftsmanRole
                    : profile.craftName,
                style: TextStyle(
                  color: AppColors.surface.withValues(alpha: 0.88),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                profile.phone,
                style: TextStyle(
                  color: AppColors.surface.withValues(alpha: 0.78),
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 12.h),
              AvailabilitySwitch(
                isAvailable: profile.isAvailable,
                isLoading: profile.isUpdatingAvailability,
                availableText: context.loc.profileAvailabilityAvailable,
                unavailableText: context.loc.profileAvailabilityUnavailable,
                availableHint: context.loc.profileAvailabilityHintAvailable,
                unavailableHint: context.loc.profileAvailabilityHintUnavailable,
                onChanged: onAvailabilityChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CraftsmanAvatar extends StatelessWidget {
  final String fullName;
  final String? avatarUrl;

  const _CraftsmanAvatar({required this.fullName, required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    final initials = _extractInitials(fullName);

    return Container(
      width: 120.w,
      height: 120.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surface, width: 3.w),
      ),
      child: ClipOval(
        child: (avatarUrl?.isNotEmpty == true)
            ? CachedNetworkImage(
                imageUrl: avatarUrl!,
                fit: BoxFit.cover,
                placeholder: (_, _) => _AvatarFallback(initials: initials),
                errorWidget: (_, _, _) => _AvatarFallback(initials: initials),
              )
            : _AvatarFallback(initials: initials),
      ),
    );
  }

  String _extractInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || (parts.length == 1 && parts.first.isEmpty)) {
      return 'U';
    }

    if (parts.length == 1) {
      final word = parts.first;
      if (word.length < 2) return word.toUpperCase();
      return word.substring(0, 2).toUpperCase();
    }

    final first = parts[0].isNotEmpty ? parts[0][0] : '';
    final second = parts[1].isNotEmpty ? parts[1][0] : '';
    final result = '$first$second'.trim();
    return result.isEmpty ? 'U' : result.toUpperCase();
  }
}

class _VerificationBadge extends StatelessWidget {
  final VerificationStatus status;

  const _VerificationBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final style = _styleForStatus(context, status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (style.icon != null)
            Icon(style.icon, color: style.foreground, size: 14.r),
          if (style.icon != null) SizedBox(width: 4.w),
          Text(
            style.label,
            style: TextStyle(
              color: style.foreground,
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  _BadgeStyle _styleForStatus(BuildContext context, VerificationStatus status) {
    switch (status) {
      case VerificationStatus.verified:
        return _BadgeStyle(
          label: context.loc.verifyVerified,
          background: AppColors.primaryLight,
          foreground: AppColors.primary,
          icon: Icons.verified_rounded,
        );
      case VerificationStatus.pending:
        return _BadgeStyle(
          label: context.loc.verifyPending,
          background: AppColors.secondaryLight,
          foreground: const Color(0xFF92400E),
          icon: Icons.hourglass_top_rounded,
        );
      case VerificationStatus.unverified:
      case VerificationStatus.rejected:
        return _BadgeStyle(
          label: context.loc.verifyUnverified,
          background: AppColors.surfaceVariant,
          foreground: AppColors.textSecondary,
          icon: Icons.info_outline_rounded,
        );
    }
  }
}

class _BadgeStyle {
  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  const _BadgeStyle({
    required this.label,
    required this.background,
    required this.foreground,
    required this.icon,
  });
}

class _CraftsmanStatsCards extends StatelessWidget {
  final CraftsmanProfileDashboardData profile;

  const _CraftsmanStatsCards({required this.profile});

  @override
  Widget build(BuildContext context) {
    final completion = (profile.analytics.completionRate.clamp(0, 100) / 100)
        .toDouble();

    return SizedBox(
      height: 132.h,
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        children: [
          ProfileStatsCard(
            width: 156.w,
            value: _formatCurrency(
              context,
              profile.analytics.currentMonthEarnings,
            ),
            label: context.loc.profileStatsMonthlyEarnings,
            valueColor: AppColors.success,
            subtitle: profile.analytics.growthPercentage >= 0
                ? context.loc.profileGrowthUp(
                    profile.analytics.growthPercentage.toStringAsFixed(1),
                  )
                : context.loc.profileGrowthDown(
                    profile.analytics.growthPercentage.abs().toStringAsFixed(1),
                  ),
          ),
          SizedBox(width: 8.w),
          ProfileStatsCard(
            width: 140.w,
            value: '${profile.avgRating.toStringAsFixed(1)} ★',
            label: context.loc.profileStatsRating,
            valueColor: AppColors.warning,
            subtitle: context.loc.statsBasedOnReviews(profile.totalReviews),
          ),
          SizedBox(width: 8.w),
          ProfileStatsCard(
            width: 145.w,
            value: '${profile.analytics.completionRate.toStringAsFixed(0)}%',
            label: context.loc.profileStatsCompletion,
            trailing: SizedBox(
              width: 24.w,
              height: 24.h,
              child: CircularProgressIndicator(
                value: completion,
                strokeWidth: 3.w,
                color: AppColors.primary,
                backgroundColor: AppColors.primaryLight,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          ProfileStatsCard(
            width: 130.w,
            value: '${profile.totalOrders}',
            label: context.loc.profileStatsTotalOrders,
          ),
        ],
      ),
    );
  }

  String _formatCurrency(BuildContext context, double amount) {
    final locale = Localizations.localeOf(context).languageCode;
    final formatter = NumberFormat.decimalPattern(locale);
    return '${formatter.format(amount.round())} ${context.loc.riyal}';
  }
}

class _CraftsmanWeeklyChart extends StatelessWidget {
  final CraftsmanProfileDashboardData profile;

  const _CraftsmanWeeklyChart({required this.profile});

  @override
  Widget build(BuildContext context) {
    final points = profile.analytics.dailyEarnings;
    final maxAmount = points.fold<double>(0, (sum, item) {
      return item.amount > sum ? item.amount : sum;
    });

    final chartMaxY = maxAmount <= 0 ? 1.0 : maxAmount * 1.25;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.loc.profileWeeklyEarningsTitle,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 6.h),
            Row(
              children: [
                Text(
                  _formatCurrency(
                    context,
                    profile.analytics.currentMonthEarnings,
                  ),
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
                const Spacer(),
                Text(
                  profile.analytics.growthPercentage >= 0
                      ? context.loc.profileGrowthUp(
                          profile.analytics.growthPercentage.toStringAsFixed(1),
                        )
                      : context.loc.profileGrowthDown(
                          profile.analytics.growthPercentage
                              .abs()
                              .toStringAsFixed(1),
                        ),
                  style: TextStyle(
                    color: profile.analytics.growthPercentage >= 0
                        ? AppColors.success
                        : AppColors.danger,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (points.isEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  context.loc.statsNoPeakDaysYet,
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
                height: 180.h,
                child: BarChart(
                  BarChartData(
                    maxY: chartMaxY,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: chartMaxY / 4,
                      getDrawingHorizontalLine: (value) =>
                          FlLine(color: AppColors.border, strokeWidth: 0.8.w),
                    ),
                    borderData: FlBorderData(show: false),
                    alignment: BarChartAlignment.spaceAround,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        fitInsideHorizontally: true,
                        fitInsideVertically: true,
                        getTooltipColor: (_) => AppColors.textPrimary,
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          final item = points[group.x.toInt()];
                          final date = DateFormat(
                            'yyyy-MM-dd',
                          ).format(item.date);
                          return BarTooltipItem(
                            '$date\n${_formatCurrency(context, item.amount)}',
                            TextStyle(
                              color: AppColors.surface,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Cairo',
                            ),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40.w,
                          interval: chartMaxY / 4,
                          getTitlesWidget: (value, _) {
                            final formatter = NumberFormat.compact();
                            return Text(
                              formatter.format(value),
                              style: TextStyle(
                                color: AppColors.textHint,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Cairo',
                              ),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            final index = value.toInt();
                            if (index < 0 || index >= points.length) {
                              return const SizedBox.shrink();
                            }

                            return Padding(
                              padding: EdgeInsets.only(top: 4.h),
                              child: Text(
                                _weekdayLetter(
                                  context,
                                  points[index].date.weekday,
                                ),
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: List.generate(points.length, (index) {
                      final amount = points[index].amount;
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: amount,
                            width: 18.w,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(6.r),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.primary,
                                AppColors.primary.withValues(alpha: 0.25),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _weekdayLetter(BuildContext context, int weekday) {
    switch (weekday) {
      case DateTime.saturday:
        return context.loc.profileWeekSat;
      case DateTime.sunday:
        return context.loc.profileWeekSun;
      case DateTime.monday:
        return context.loc.profileWeekMon;
      case DateTime.tuesday:
        return context.loc.profileWeekTue;
      case DateTime.wednesday:
        return context.loc.profileWeekWed;
      case DateTime.thursday:
        return context.loc.profileWeekThu;
      case DateTime.friday:
        return context.loc.profileWeekFri;
      default:
        return '';
    }
  }

  String _formatCurrency(BuildContext context, double amount) {
    final locale = Localizations.localeOf(context).languageCode;
    final formatter = NumberFormat.decimalPattern(locale);
    return '${formatter.format(amount.round())} ${context.loc.riyal}';
  }
}

class _ProjectedRevenueCard extends StatelessWidget {
  final CraftsmanProfileDashboardData profile;

  const _ProjectedRevenueCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final formatter = NumberFormat.decimalPattern(locale);
    final amount =
        '${formatter.format(profile.analytics.pendingRevenue.round())} ${context.loc.riyal}';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: AppColors.secondaryLight,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.secondary),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.loc.profileProjectedRevenue,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              amount,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 23.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              context.loc.profileProjectedRevenueHint(profile.activeOrders),
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12.sp,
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

class _CraftsmanLogoutButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CraftsmanLogoutButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.dangerLight,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: AppColors.danger,
                size: 20.r,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              context.loc.profileLogout,
              style: TextStyle(
                color: AppColors.danger,
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CraftsmanFooter extends StatelessWidget {
  final String version;

  const _CraftsmanFooter({required this.version});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${context.loc.appTitle}  v$version',
          style: TextStyle(
            color: AppColors.textHint,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          context.loc.profileCopyright,
          style: TextStyle(
            color: AppColors.textHint,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}

class _CraftsmanErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _CraftsmanErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColors.danger,
              size: 42.r,
            ),
            SizedBox(height: 12.h),
            Text(
              context.loc.profileLoadError,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 12.h),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.loc.retryBtn),
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  final String initials;

  const _AvatarFallback({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryDark,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: AppColors.surface,
          fontSize: 34.sp,
          fontWeight: FontWeight.w700,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }
}
