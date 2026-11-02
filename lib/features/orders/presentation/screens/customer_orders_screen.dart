import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/presentation/providers/customer/customer_order_notifier.dart';
import 'package:harafi/features/orders/presentation/providers/customer/customer_order_state.dart';
import 'package:harafi/features/orders/presentation/widgets/customer/order_card_customer.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import 'package:shimmer/shimmer.dart';

class CustomerOrdersScreen extends ConsumerWidget {
  const CustomerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(customerOrderNotifierProvider);
    final state =
        stateAsync.asData?.value ?? const CustomerOrderState.loading();

    ref.listen(customerOrderNotifierProvider, (previous, next) {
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
    });

    final notifier = ref.read(customerOrderNotifierProvider.notifier);
    final counts = state.filterCounts;
    final pendingCount = state.pendingOrdersCount;
    final activeCount = state.activeOrdersCount;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SharedAppBar(title: 'طلباتي'),
      body: SafeArea(
        child: Column(
          children: [
            _Header(pendingCount: pendingCount, activeCount: activeCount),
            SizedBox(height: 10.h),
            _SummaryStrip(
              allCount: counts[CustomerOrderFilter.all] ?? 0,
              activeCount: activeCount,
              completedCount: counts[CustomerOrderFilter.completed] ?? 0,
              cancelledCount: counts[CustomerOrderFilter.cancelled] ?? 0,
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
                ref: ref,
                state: state,
                stateAsync: stateAsync,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required WidgetRef ref,
    required CustomerOrderState state,
    required AsyncValue<CustomerOrderState> stateAsync,
  }) {
    final notifier = ref.read(customerOrderNotifierProvider.notifier);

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
          return _CustomerEmptyState(filter: loaded.filter);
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
              return OrderCardCustomer(
                order: order,
                isUpdating: loaded.isUpdating,
                onCancelOrder: notifier.cancelOrder,
                onApproveOffer: notifier.approveQuotedOrder,
              );
            },
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.pendingCount, required this.activeCount});

  final int pendingCount;
  final int activeCount;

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
            'متابعة الطلبات',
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
                  'لديك $activeCount طلب نشط',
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
    required this.allCount,
    required this.activeCount,
    required this.completedCount,
    required this.cancelledCount,
  });

  final int allCount;
  final int activeCount;
  final int completedCount;
  final int cancelledCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        children: [
          _SummaryCard(label: 'الكل', value: allCount),
          SizedBox(width: 8.w),
          _SummaryCard(label: 'نشطة', value: activeCount, highlighted: true),
          SizedBox(width: 8.w),
          _SummaryCard(label: 'مكتملة', value: completedCount),
          SizedBox(width: 8.w),
          _SummaryCard(label: 'ملغية', value: cancelledCount),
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
  });

  final String label;
  final int value;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.w,
      height: 80.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: highlighted ? AppColors.primaryLight : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
        border: highlighted
            ? null
            : Border.all(color: AppColors.border, width: 1.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value.toString(),
            style: TextStyle(
              color: highlighted ? AppColors.primary : AppColors.textPrimary,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: highlighted ? AppColors.primary : AppColors.textSecondary,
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

  final CustomerOrderFilter selectedFilter;
  final Map<CustomerOrderFilter, int> counts;
  final ValueChanged<CustomerOrderFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (filter: CustomerOrderFilter.all, label: 'الكل'),
      (filter: CustomerOrderFilter.pending, label: 'قيد الانتظار'),
      (filter: CustomerOrderFilter.accepted, label: 'مقبول'),
      (filter: CustomerOrderFilter.inProgress, label: 'جاري'),
      (filter: CustomerOrderFilter.completed, label: 'مكتمل'),
      (filter: CustomerOrderFilter.cancelled, label: 'ملغي'),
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
              child: Text(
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
            ),
          );
        },
      ),
    );
  }
}

class _CustomerEmptyState extends StatelessWidget {
  const _CustomerEmptyState({required this.filter});

  final CustomerOrderFilter filter;

  @override
  Widget build(BuildContext context) {
    final data = switch (filter) {
      CustomerOrderFilter.all => (
        icon: '📋',
        title: 'لا توجد طلبات بعد',
        subtitle: 'ابدأ بالبحث عن حرفي مناسب',
        button: 'ابحث الآن',
      ),
      CustomerOrderFilter.pending => (
        icon: '⏳',
        title: 'لا توجد طلبات قيد الانتظار',
        subtitle: '',
        button: '',
      ),
      CustomerOrderFilter.inProgress => (
        icon: '🔨',
        title: 'لا يوجد عمل جارٍ حالياً',
        subtitle: '',
        button: '',
      ),
      CustomerOrderFilter.completed => (
        icon: '✅',
        title: 'لم تكتمل أي طلبات بعد',
        subtitle: '',
        button: '',
      ),
      CustomerOrderFilter.cancelled => (
        icon: '❌',
        title: 'لا توجد طلبات ملغية',
        subtitle: '',
        button: '',
      ),
      CustomerOrderFilter.accepted => (
        icon: '📨',
        title: 'لا توجد طلبات مقبولة حالياً',
        subtitle: '',
        button: '',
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
            if (data.button.isNotEmpty) ...[
              SizedBox(height: 14.h),
              ElevatedButton(
                onPressed: () => context.push(AppRoutes.search.path),
                child: Text(
                  data.button,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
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
            height: 220.h,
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
