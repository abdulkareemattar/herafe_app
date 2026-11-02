import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_filter_provider.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:harafi/features/orders/presentation/widgets/order_card_widget.dart';
import 'package:harafi/features/orders/presentation/widgets/order_filter_chip_widget.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

import 'package:harafi/core/enums/status_enums.dart';

class CraftsmanOrdersScreen extends ConsumerWidget {
  const CraftsmanOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(ordersFilterProvider);
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(
        title: context.loc.ordersTitle,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  OrderFilterChipWidget(
                    label: context.loc.statusPending,
                    currentType: OrderFilterType.active,
                    selectedType: filter,
                  ),
                  SizedBox(width: 8.w),
                  OrderFilterChipWidget(
                    label: context.loc.statusAccepted,
                    currentType: OrderFilterType.all,
                    selectedType: filter,
                  ),
                  SizedBox(width: 8.w),
                  OrderFilterChipWidget(
                    label: context.loc.statusInProgress,
                    currentType: OrderFilterType.completed,
                    selectedType: filter,
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: ordersAsync.when(
              data: (orders) {
                final pendingCount = orders
                    .where((o) => o.status == OrderStatus.pending)
                    .length;

                List<OrderEntity> filteredList = orders;
                if (filter == OrderFilterType.active) {
                  filteredList = orders
                      .where((o) => o.status == OrderStatus.pending)
                      .toList();
                } else if (filter == OrderFilterType.all) {
                  filteredList = orders
                      .where((o) => o.status == OrderStatus.accepted)
                      .toList();
                } else if (filter == OrderFilterType.completed) {
                  filteredList = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.inProgress ||
                            o.status == OrderStatus.completed,
                      )
                      .toList();
                }

                return Column(
                  children: [
                    if (filter == OrderFilterType.active && pendingCount > 0)
                      Padding(
                        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
                        child: Container(
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F9FD),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD6E3FF),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Text(
                                  "تنبيه",
                                  style: TextStyle(
                                    color: AppTheme.primary,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "طلبات قيد الانتظار",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                "لديك $pendingCount طلبات جديدة تحتاج لمراجعتك",
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    Expanded(
                      child: filteredList.isEmpty
                          ? Center(child: Text(context.loc.noOrders))
                          : ListView.separated(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 20.h,
                              ),
                              itemCount: filteredList.length,
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 16.h),
                              itemBuilder: (context, index) {
                                return OrderCard(
                                  order: filteredList[index],
                                  isCraftsman: true,
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
              loading: () => LoadingListWidget(itemCount: 5, height: 150.h),
              error: (err, stack) =>
                  Center(child: Text(context.loc.errorLoadingData)),
            ),
          ),
        ],
      ),
    );
  }
}
