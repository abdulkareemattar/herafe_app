import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/presentation/providers/craftsman/craftsman_order_notifier.dart';
import 'package:harafi/features/orders/presentation/providers/craftsman/craftsman_order_state.dart';
import 'package:harafi/features/orders/presentation/utils/order_ui_formatters.dart';
import 'package:harafi/features/orders/presentation/widgets/craftsman/order_card_craftsman.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import 'package:shimmer/shimmer.dart';

class CraftsmanOrdersScreen extends ConsumerWidget {
  const CraftsmanOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(craftsmanOrderNotifierProvider);
    final state =
        stateAsync.asData?.value ?? const CraftsmanOrderState.loading();

    ref.listen(craftsmanOrderNotifierProvider, (previous, next) {
      final previousState = previous?.asData?.value;
      final nextState = next.asData?.value;
      if (nextState == null) return;

      nextState.maybeMap(
        error: (error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error.message,
                style: TextStyle(fontFamily: 'Cairo', fontSize: 13.sp),
              ),
              backgroundColor: AppColors.danger,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        },
        orElse: () {},
      );

      if (previousState?.isUpdating == true &&
          nextState.isLoaded &&
          nextState.isUpdating == false) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'تم تحديث حالة الطلب بنجاح',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 13.sp),
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        );
      }
    });

    final notifier = ref.read(craftsmanOrderNotifierProvider.notifier);
    final counts = state.filterCounts;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SharedAppBar(title: 'طلبات العمل'),
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              craftsmanName: state.craftsmanName,
              pendingCount: state.newOrdersCount,
            ),
            SizedBox(height: 10.h),
            _SummaryStrip(
              newCount: state.newOrdersCount,
              activeCount: state.activeOrdersCount,
              completedCount: state.completedOrdersCount,
              totalEarnings: state.totalEarnings,
            ),
            SizedBox(height: 10.h),
            _FilterTabs(
              selectedFilter: state.selectedFilter,
              counts: counts,
              onSelected: notifier.setFilter,
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: _buildBody(
                context: context,
                state: state,
                stateAsync: stateAsync,
                ref: ref,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required CraftsmanOrderState state,
    required AsyncValue<CraftsmanOrderState> stateAsync,
    required WidgetRef ref,
  }) {
    final notifier = ref.read(craftsmanOrderNotifierProvider.notifier);

    if (stateAsync.isLoading && stateAsync.asData?.value == null) {
      return const _OrdersShimmer();
    }

    if (stateAsync.hasError && stateAsync.asData?.value == null) {
      return _ErrorState(
        message: stateAsync.error.toString(),
        onRetry: notifier.refreshOrders,
      );
    }

    return state.map(
      loading: (_) => const _OrdersShimmer(),
      error: (error) =>
          _ErrorState(message: error.message, onRetry: notifier.refreshOrders),
      loaded: (loaded) {
        final orders = state.filteredOrders;

        if (orders.isEmpty) {
          return _CraftsmanEmptyState(filter: loaded.filter);
        }

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: notifier.refreshOrders,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return OrderCardCraftsman(
                order: order,
                isUpdating: loaded.isUpdating,
                onSubmitOffer:
                    (orderId, {required double quotedPrice, String? note}) {
                      return notifier.acceptOrder(
                        orderId,
                        quotedPrice: quotedPrice,
                        craftsmanNotes: note,
                      );
                    },
                onReject: notifier.rejectOrder,
                onCompleteWork: (orderId, {required finalPrice, note}) {
                  return notifier.completeWork(
                    orderId,
                    finalPrice: finalPrice,
                    craftsmanNotes: note,
                  );
                },
                onSaveNote: notifier.saveCraftsmanNote,
              );
            },
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.craftsmanName, required this.pendingCount});

  final String craftsmanName;
  final int pendingCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 12.h),
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppShadows.light,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مرحباً، $craftsmanName 👋',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  'لديك $pendingCount طلبات جديدة',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              if (pendingCount > 0)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: AppColors.dangerLight,
                    borderRadius: BorderRadius.circular(999.r),
                  ),
                  child: Text(
                    'جديد $pendingCount',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({
    required this.newCount,
    required this.activeCount,
    required this.completedCount,
    required this.totalEarnings,
  });

  final int newCount;
  final int activeCount;
  final int completedCount;
  final double totalEarnings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        children: [
          _SummaryCard(
            label: 'جديدة',
            value: newCount.toString(),
            highlighted: true,
            highlightedColor: AppColors.secondary,
            highlightedBackground: AppColors.secondaryLight,
          ),
          SizedBox(width: 8.w),
          _SummaryCard(label: 'نشطة', value: activeCount.toString()),
          SizedBox(width: 8.w),
          _SummaryCard(label: 'مكتملة', value: completedCount.toString()),
          SizedBox(width: 8.w),
          _SummaryCard(
            label: 'إجمالي ل.س',
            value: OrderUiFormatters.formatCurrency(totalEarnings),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    this.highlighted = false,
    this.highlightedColor = AppColors.primary,
    this.highlightedBackground = AppColors.primaryLight,
  });

  final String label;
  final String value;
  final bool highlighted;
  final Color highlightedColor;
  final Color highlightedBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78.w,
      height: 80.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: highlighted ? highlightedBackground : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: highlighted
            ? null
            : Border.all(color: AppColors.border, width: 1.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: highlighted ? highlightedColor : AppColors.textPrimary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: highlighted ? highlightedColor : AppColors.textSecondary,
              fontSize: 11.sp,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({
    required this.selectedFilter,
    required this.counts,
    required this.onSelected,
  });

  final CraftsmanOrderFilter selectedFilter;
  final Map<CraftsmanOrderFilter, int> counts;
  final ValueChanged<CraftsmanOrderFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (filter: CraftsmanOrderFilter.all, label: 'الكل'),
      (filter: CraftsmanOrderFilter.pending, label: 'جديد'),
      (filter: CraftsmanOrderFilter.accepted, label: 'مقبول'),
      (filter: CraftsmanOrderFilter.inProgress, label: 'جاري'),
      (filter: CraftsmanOrderFilter.completed, label: 'مكتمل'),
      (filter: CraftsmanOrderFilter.rejected, label: 'مرفوض'),
    ];

    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final item = tabs[index];
          final isSelected = item.filter == selectedFilter;
          final count = counts[item.filter] ?? 0;

          return InkWell(
            borderRadius: BorderRadius.circular(999.r),
            onTap: () => onSelected(item.filter),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Row(
                children: [
                  Text(
                    '${item.label} $count',
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.surface
                          : AppColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  if (item.filter == CraftsmanOrderFilter.pending &&
                      count > 0) ...[
                    SizedBox(width: 6.w),
                    _PulseDot(color: AppColors.danger, size: 7.r),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CraftsmanEmptyState extends StatelessWidget {
  const _CraftsmanEmptyState({required this.filter});

  final CraftsmanOrderFilter filter;

  @override
  Widget build(BuildContext context) {
    final data = switch (filter) {
      CraftsmanOrderFilter.pending => (
        icon: '📬',
        title: 'لا توجد طلبات جديدة',
        subtitle: 'ستظهر هنا طلبات الزبائن الجديدة',
      ),
      CraftsmanOrderFilter.inProgress => (
        icon: '🔨',
        title: 'لا يوجد عمل جارٍ',
        subtitle: '',
      ),
      CraftsmanOrderFilter.completed => (
        icon: '🏆',
        title: 'لا توجد طلبات مكتملة بعد',
        subtitle: 'أكمل أول طلب وابنِ سمعتك!',
      ),
      CraftsmanOrderFilter.rejected => (
        icon: '📁',
        title: 'لا توجد طلبات مرفوضة',
        subtitle: '',
      ),
      CraftsmanOrderFilter.accepted => (
        icon: '✅',
        title: 'لا توجد طلبات مقبولة حالياً',
        subtitle: '',
      ),
      CraftsmanOrderFilter.all => (
        icon: '📋',
        title: 'لا توجد طلبات حالياً',
        subtitle: '',
      ),
    };

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data.icon, style: TextStyle(fontSize: 64.sp)),
            SizedBox(height: 10.h),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            if (data.subtitle.isNotEmpty) ...[
              SizedBox(height: 6.h),
              Text(
                data.subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13.sp,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OrdersShimmer extends StatelessWidget {
  const _OrdersShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      itemCount: 3,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: const Color(0xFFE2E8F0),
          highlightColor: const Color(0xFFF8FAFC),
          child: Container(
            height: 250.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('😕', style: TextStyle(fontSize: 42.sp)),
            SizedBox(height: 8.h),
            Text(
              'حدث خطأ في تحميل الطلبات',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.sp,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 12.h),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(
                'حاول مرة أخرى',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w700,
                  fontSize: 13.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.3, end: 1.0).animate(_controller),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
      ),
    );
  }
}
