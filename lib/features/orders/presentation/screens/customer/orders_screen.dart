import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_filter_provider.dart';
import 'package:harafi/core/enums/user_role_enums.dart' as role_enums;
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:harafi/features/orders/presentation/widgets/order_card_widget.dart';
import 'package:harafi/features/orders/presentation/widgets/order_filter_chip_widget.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(ordersFilterProvider);
    final ordersAsync = ref.watch(ordersProvider);
    final user = ref.watch(authProvider).whenOrNull(authenticated: (u, _) => u);
    final isCraftsman = user?.role == role_enums.UserRole.craftsman;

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
                    label: context.loc.all,
                    currentType: OrderFilterType.all,
                    selectedType: filter,
                  ),
                  SizedBox(width: 8.w),
                  OrderFilterChipWidget(
                    label: context.loc.statusInProgress, // "نشطة"
                    currentType: OrderFilterType.active,
                    selectedType: filter,
                  ),
                  SizedBox(width: 8.w),
                  OrderFilterChipWidget(
                    label: context.loc.statusCompleted,
                    currentType: OrderFilterType.completed,
                    selectedType: filter,
                  ),
                  SizedBox(width: 8.w),
                  OrderFilterChipWidget(
                    label: context.loc.statusCancelled,
                    currentType: OrderFilterType.cancelled,
                    selectedType: filter,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ordersAsync.when(
              data: (orders) {
                List<OrderEntity> filteredList = orders;
                if (filter == OrderFilterType.active) {
                  filteredList = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.accepted ||
                            o.status == OrderStatus.inProgress,
                      )
                      .toList();
                } else if (filter == OrderFilterType.completed) {
                  filteredList = orders
                      .where((o) => o.status == OrderStatus.completed)
                      .toList();
                } else if (filter == OrderFilterType.cancelled) {
                  filteredList = orders
                      .where(
                        (o) =>
                            o.status == OrderStatus.cancelled ||
                            o.status == OrderStatus.rejected,
                      )
                      .toList();
                }

                if (filteredList.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64.r,
                          color: AppTheme.textHint,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          context.loc.noOrders,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          context.loc.noOrdersSub,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppTheme.textHint,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  itemCount: filteredList.length,
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    return OrderCard(
                      order: filteredList[index],
                      isCraftsman: isCraftsman,
                    );
                  },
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
