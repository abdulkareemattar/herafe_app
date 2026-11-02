import 'dart:math' as math;
import 'dart:ui';

import 'package:countup/countup.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/profile/domain/entities/analytics_time_filter.dart';
import 'package:harafi/features/profile/domain/entities/craftsman_analytics_entity.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_analytics_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_provider.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

class CraftsmanStatsScreen extends ConsumerWidget {
  const CraftsmanStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(craftsmanAnalyticsFilterProvider);
    final analyticsAsync = ref.watch(
      craftsmanAnalyticsProvider(selectedFilter),
    );
    final profileAsync = ref.watch(craftsmanProfileProvider);
    final authState = ref.watch(authProvider);

    final userName = authState.maybeWhen(
      authenticated: (user, _) {
        final value = user.fullName?.trim();
        if (value == null || value.isEmpty) {
          return context.loc.craftsmanRole;
        }
        return value;
      },
      orElse: () => context.loc.craftsmanRole,
    );

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(title: context.loc.navStats),
      body: Stack(
        children: [
          const _DashboardBackground(),
          RefreshIndicator(
            color: AppTheme.primary,
            onRefresh: () async {
              ref.invalidate(craftsmanAnalyticsProvider(selectedFilter));
              await ref.read(craftsmanAnalyticsProvider(selectedFilter).future);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              children: [
                _DashboardHeaderCard(
                  userName: userName,
                  profileAsync: profileAsync,
                ),
                SizedBox(height: 14.h),
                _TimeFilterChips(
                  selectedFilter: selectedFilter,
                  onChanged: (value) {
                    ref
                        .read(craftsmanAnalyticsFilterProvider.notifier)
                        .changeFilter(value);
                  },
                ),
                SizedBox(height: 16.h),
                analyticsAsync.when(
                  data: (analytics) {
                    final hasAchievement =
                        analytics.completionRate >= 90 &&
                        analytics.currentMonthEarnings > 0;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _FinancialOverviewCard(analytics: analytics),
                        SizedBox(height: 16.h),
                        Text(
                          context.loc.statsWorkPerformance,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _CompletionGaugeCard(
                                completionRate: analytics.completionRate,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: _RetentionCard(
                                percentage: analytics.repeatCustomersPercentage,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _ProjectedRevenueCard(
                                projectedRevenue: analytics.pendingRevenue,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: _OverallRatingCard(
                                profileAsync: profileAsync,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        _PeakHeatmapCard(points: analytics.dailyEarnings),
                        if (hasAchievement) ...[
                          SizedBox(height: 12.h),
                          const _AchievementCard(),
                        ],
                        SizedBox(height: 18.h),
                      ],
                    );
                  },
                  loading: () => const _LoadingState(),
                  error: (_, _) {
                    return _ErrorState(
                      onRetry: () {
                        ref.invalidate(
                          craftsmanAnalyticsProvider(selectedFilter),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardBackground extends StatelessWidget {
  const _DashboardBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primaryDark.withValues(alpha: 0.18),
                  AppTheme.background,
                  AppColors.primaryLight.withValues(alpha: 0.55),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: -80.h,
          right: -60.w,
          child: _BlurCircle(
            size: 220.w,
            color: AppTheme.primary.withValues(alpha: 0.22),
          ),
        ),
        Positioned(
          bottom: -100.h,
          left: -60.w,
          child: _BlurCircle(
            size: 240.w,
            color: AppColors.secondary.withValues(alpha: 0.16),
          ),
        ),
      ],
    );
  }
}

class _BlurCircle extends StatelessWidget {
  const _BlurCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(width: size, height: size, color: color),
      ),
    );
  }
}

class _DashboardHeaderCard extends StatelessWidget {
  const _DashboardHeaderCard({
    required this.userName,
    required this.profileAsync,
  });

  final String userName;
  final AsyncValue profileAsync;

  @override
  Widget build(BuildContext context) {
    final isAvailable = profileAsync.maybeWhen(
      data: (profile) => profile?.isAvailable ?? false,
      orElse: () => false,
    );

    return _GlassCard(
      child: Row(
        children: [
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: AppTheme.surface.withValues(alpha: 0.66),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: AppTheme.textPrimary,
              size: 22.r,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  context.loc.statsWelcomeCraftsman(userName),
                  textAlign: TextAlign.right,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: (isAvailable ? AppTheme.success : AppTheme.danger)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(
                      color: (isAvailable ? AppTheme.success : AppTheme.danger)
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 8.r,
                        color: isAvailable ? AppTheme.success : AppTheme.danger,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        isAvailable
                            ? context.loc.statsOnlineAvailable
                            : context.loc.statsOffline,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isAvailable
                              ? AppTheme.success
                              : AppTheme.danger,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: isAvailable ? AppTheme.success : AppTheme.danger,
                        size: 16.r,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeFilterChips extends StatelessWidget {
  const _TimeFilterChips({
    required this.selectedFilter,
    required this.onChanged,
  });

  final AnalyticsTimeFilter selectedFilter;
  final ValueChanged<AnalyticsTimeFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 8.w,
      runSpacing: 8.h,
      children: AnalyticsTimeFilter.values.map((item) {
        final isSelected = item == selectedFilter;

        return ChoiceChip(
          label: Text(_labelFor(context, item)),
          selected: isSelected,
          onSelected: (_) => onChanged(item),
          showCheckmark: false,
          backgroundColor: AppTheme.surface.withValues(alpha: 0.45),
          selectedColor: AppTheme.primary.withValues(alpha: 0.16),
          side: BorderSide(
            color: isSelected
                ? AppTheme.primary.withValues(alpha: 0.35)
                : AppTheme.border.withValues(alpha: 0.6),
          ),
          labelStyle: context.textTheme.bodySmall?.copyWith(
            color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999.r),
          ),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        );
      }).toList(),
    );
  }

  String _labelFor(BuildContext context, AnalyticsTimeFilter filter) {
    switch (filter) {
      case AnalyticsTimeFilter.currentMonth:
        return context.loc.statsFilterCurrentMonth;
      case AnalyticsTimeFilter.last3Months:
        return context.loc.statsFilterLastThreeMonths;
      case AnalyticsTimeFilter.yearly:
        return context.loc.statsFilterYearly;
    }
  }
}

class _FinancialOverviewCard extends StatelessWidget {
  const _FinancialOverviewCard({required this.analytics});

  final CraftsmanAnalyticsEntity analytics;

  @override
  Widget build(BuildContext context) {
    final isPositiveGrowth = analytics.growthPercentage >= 0;
    final growthColor = isPositiveGrowth ? AppTheme.success : AppTheme.danger;
    final growthIcon = isPositiveGrowth
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;
    final growthValue = analytics.growthPercentage.abs();

    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.loc.statsFinancialOverviewCurrentMonth,
            textAlign: TextAlign.right,
            style: context.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            context.loc.statsTotalEarnings,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6.h),
          Countup(
            begin: 0,
            end: analytics.currentMonthEarnings,
            duration: const Duration(milliseconds: 1400),
            separator: ',',
            style: context.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w900,
            ),
            precision: 0,
            suffix: ' ${context.loc.riyal}',
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  isPositiveGrowth
                      ? context.loc.statsGrowthUpComparedToLastMonth(
                          growthValue,
                        )
                      : context.loc.statsGrowthDownComparedToLastMonth(
                          growthValue,
                        ),
                  textAlign: TextAlign.right,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: growthColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              Icon(growthIcon, color: growthColor, size: 18.r),
            ],
          ),
          SizedBox(height: 14.h),
          _EarningsChart(points: analytics.dailyEarnings),
        ],
      ),
    );
  }
}

class _EarningsChart extends StatelessWidget {
  const _EarningsChart({required this.points});

  final List<DailyEarningsPointEntity> points;

  @override
  Widget build(BuildContext context) {
    final chartPoints = points.isEmpty ? _defaultPoints() : points;
    final maxAmount = chartPoints.fold<double>(
      0,
      (maxValue, item) => math.max(maxValue, item.amount),
    );
    final double maxY = maxAmount <= 0 ? 100.0 : maxAmount * 1.25;

    return SizedBox(
      height: 190.h,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (chartPoints.length - 1).toDouble(),
          minY: 0,
          maxY: maxY,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: maxY / 4,
            getDrawingHorizontalLine: (_) => FlLine(
              color: AppTheme.border.withValues(alpha: 0.35),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28.h,
                interval: 1,
                getTitlesWidget: (value, _) {
                  final index = value.toInt();
                  if (index < 0 || index >= chartPoints.length) {
                    return const SizedBox.shrink();
                  }

                  final label = DateFormat('d').format(chartPoints[index].date);
                  return Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: AppTheme.textHint,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipColor: (_) => AppColors.primaryDark,
              getTooltipItems: (spots) {
                return spots.map((spot) {
                  final index = spot.x.toInt();
                  if (index < 0 || index >= chartPoints.length) {
                    return null;
                  }

                  final point = chartPoints[index];
                  final locale = Localizations.localeOf(
                    context,
                  ).toLanguageTag();
                  final date = DateFormat('dd MMM', locale).format(point.date);

                  return LineTooltipItem(
                    '$date\n${_formatCurrency(context, point.amount)}',
                    TextStyle(
                      color: AppTheme.surface,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                }).toList();
              },
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: chartPoints
                  .asMap()
                  .entries
                  .map(
                    (entry) => FlSpot(entry.key.toDouble(), entry.value.amount),
                  )
                  .toList(),
              isCurved: true,
              color: AppTheme.primary,
              barWidth: 3.w,
              dotData: FlDotData(
                show: true,
                getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                  radius: 3.2.r,
                  color: AppTheme.surface,
                  strokeWidth: 2.w,
                  strokeColor: AppTheme.primary,
                ),
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.primary.withValues(alpha: 0.32),
                    AppTheme.primary.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<DailyEarningsPointEntity> _defaultPoints() {
    final now = DateTime.now();
    return List<DailyEarningsPointEntity>.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      return DailyEarningsPointEntity(date: date, amount: 0);
    });
  }
}

class _CompletionGaugeCard extends StatelessWidget {
  const _CompletionGaugeCard({required this.completionRate});

  final double completionRate;

  @override
  Widget build(BuildContext context) {
    final double safeRate = completionRate.clamp(0, 100).toDouble();
    final gaugeColor = _gaugeColor(safeRate);

    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.loc.statsCompletionRate,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            height: 148.h,
            child: SfRadialGauge(
              axes: [
                RadialAxis(
                  showLabels: false,
                  showTicks: false,
                  minimum: 0,
                  maximum: 100,
                  startAngle: 270,
                  endAngle: 270,
                  radiusFactor: 0.96,
                  axisLineStyle: AxisLineStyle(
                    thickness: 0.2,
                    thicknessUnit: GaugeSizeUnit.factor,
                    color: AppTheme.border.withValues(alpha: 0.45),
                  ),
                  pointers: [
                    RangePointer(
                      value: safeRate,
                      width: 0.2,
                      sizeUnit: GaugeSizeUnit.factor,
                      color: gaugeColor,
                      enableAnimation: true,
                      animationDuration: 1300,
                      cornerStyle: CornerStyle.bothCurve,
                    ),
                  ],
                  annotations: [
                    GaugeAnnotation(
                      angle: 90,
                      positionFactor: 0,
                      widget: Countup(
                        begin: 0,
                        end: safeRate.toDouble(),
                        duration: const Duration(milliseconds: 1200),
                        precision: 1,
                        suffix: '%',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _gaugeColor(num value) {
    if (value < 60) return AppTheme.danger;
    if (value <= 80) return AppColors.warning;
    return AppTheme.success;
  }
}

class _RetentionCard extends StatelessWidget {
  const _RetentionCard({required this.percentage});

  final double percentage;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.loc.statsCustomerRetention,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.people_alt_rounded,
              color: AppTheme.primary,
              size: 22.r,
            ),
          ),
          SizedBox(height: 16.h),
          Countup(
            begin: 0,
            end: percentage,
            duration: const Duration(milliseconds: 1200),
            precision: 1,
            suffix: '%',
            style: context.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            context.loc.statsRepeatCustomersHint,
            textAlign: TextAlign.right,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectedRevenueCard extends StatelessWidget {
  const _ProjectedRevenueCard({required this.projectedRevenue});

  final double projectedRevenue;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.loc.statsProjectedRevenueSoon,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Countup(
                  begin: 0,
                  end: projectedRevenue,
                  duration: const Duration(milliseconds: 1200),
                  separator: ',',
                  precision: 0,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w900,
                  ),
                  suffix: ' ${context.loc.riyal}',
                ),
              ),
              SizedBox(width: 6.w),
              Icon(
                Icons.schedule_rounded,
                color: AppColors.secondary,
                size: 18.r,
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            context.loc.statsProjectedRevenueHint,
            textAlign: TextAlign.right,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverallRatingCard extends StatelessWidget {
  const _OverallRatingCard({required this.profileAsync});

  final AsyncValue profileAsync;

  @override
  Widget build(BuildContext context) {
    final rating = profileAsync.maybeWhen(
      data: (profile) => profile?.avgRating ?? 0,
      orElse: () => 0,
    );

    final reviewCount = profileAsync.maybeWhen(
      data: (profile) => profile?.totalReviews ?? 0,
      orElse: () => 0,
    );

    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.loc.statsOverallRating,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                rating.toStringAsFixed(1),
                style: context.textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(width: 6.w),
              Icon(Icons.star_rounded, size: 20.r, color: AppColors.secondary),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            context.loc.statsBasedOnReviews(reviewCount),
            textAlign: TextAlign.right,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _PeakHeatmapCard extends StatelessWidget {
  const _PeakHeatmapCard({required this.points});

  final List<DailyEarningsPointEntity> points;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final values = points.isEmpty ? _defaultPoints() : points;
    final maxAmount = values.fold<double>(
      0,
      (maxValue, point) => math.max(maxValue, point.amount),
    );

    final topDays = [...values]..sort((a, b) => b.amount.compareTo(a.amount));

    final peakLabels = topDays
        .where((item) => item.amount > 0)
        .take(2)
        .map((item) => DateFormat('EEEE', locale).format(item.date))
        .toList();

    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            context.loc.statsPeakWork,
            style: context.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            context.loc.statsPeakWorkDescription,
            textAlign: TextAlign.right,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          SizedBox(height: 12.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: values.map((point) {
                final intensity = maxAmount <= 0 ? 0 : point.amount / maxAmount;
                final cellColor = AppTheme.primary.withValues(
                  alpha: 0.15 + (intensity * 0.75),
                );
                final dayLabel = DateFormat('E', locale).format(point.date);

                return Padding(
                  padding: EdgeInsetsDirectional.only(end: 8.w),
                  child: Column(
                    children: [
                      Container(
                        width: 30.w,
                        height: 54.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: cellColor,
                          border: Border.all(
                            color: AppTheme.primary.withValues(alpha: 0.32),
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        dayLabel,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textHint,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            peakLabels.isEmpty
                ? context.loc.statsNoPeakDaysYet
                : context.loc.statsPeakWorkAdvice(peakLabels.join(' و ')),
            textAlign: TextAlign.right,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  List<DailyEarningsPointEntity> _defaultPoints() {
    final now = DateTime.now();
    return List<DailyEarningsPointEntity>.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      return DailyEarningsPointEntity(date: date, amount: 0);
    });
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard();

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: Row(
        children: [
          SizedBox(
            width: 86.w,
            height: 86.h,
            child: Lottie.asset(
              'assets/lottie/empty_state.json',
              repeat: true,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  context.loc.statsAchievementTitle,
                  textAlign: TextAlign.right,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppTheme.success,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  context.loc.statsAchievementSubtitle,
                  textAlign: TextAlign.right,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SkeletonCard(height: 280.h),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: _SkeletonCard(height: 190.h)),
            SizedBox(width: 10.w),
            Expanded(child: _SkeletonCard(height: 190.h)),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(child: _SkeletonCard(height: 130.h)),
            SizedBox(width: 10.w),
            Expanded(child: _SkeletonCard(height: 130.h)),
          ],
        ),
        SizedBox(height: 12.h),
        _SkeletonCard(height: 190.h),
      ],
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppTheme.surface.withValues(alpha: 0.45),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.55)),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Icon(Icons.analytics_outlined, size: 42.r, color: AppTheme.danger),
          SizedBox(height: 10.h),
          Text(
            context.loc.statsAnalyticsLoadError,
            textAlign: TextAlign.right,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 12.h),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh_rounded, size: 18.r),
              label: Text(context.loc.statsRetry),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: padding ?? EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.surface.withValues(alpha: 0.72),
                AppTheme.surface.withValues(alpha: 0.48),
              ],
            ),
            border: Border.all(color: AppTheme.surface.withValues(alpha: 0.72)),
            boxShadow: [
              BoxShadow(
                color: AppTheme.textPrimary.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: Offset(0, 12.h),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

String _formatCurrency(BuildContext context, double amount) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final formatter = NumberFormat.decimalPattern(locale);
  return '${formatter.format(amount.round())} ${context.loc.riyal}';
}
