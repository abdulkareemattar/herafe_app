import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';

class OrderDetailScreen extends ConsumerWidget {
  final OrderEntity order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'تفاصيل الطلب',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: const SizedBox(),
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward, color: AppTheme.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusTracker(order.status),
            SizedBox(height: 24.h),
            _buildSectionTitle('بيانات الخدمة'),
            SizedBox(height: 12.h),
            _buildServiceBox(),
            SizedBox(height: 24.h),
            if (order.craftsmanName != null) ...[
              _buildSectionTitle('الحرفي المكلّف'),
              SizedBox(height: 12.h),
              _buildCraftsmanBox(),
              SizedBox(height: 24.h),
            ],
            if (order.status == OrderStatus.pending ||
                order.status == OrderStatus.accepted)
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppTheme.danger.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cancel_outlined,
                          color: AppTheme.danger,
                          size: 20.r,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'إلغاء الطلب',
                          style: TextStyle(
                            color: AppTheme.danger,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'لا يمكن إلغاء الطلب بعد وصول الحرفي لموقع العمل إلا بموافقة الطرفين.',
                      style: TextStyle(
                        color: AppTheme.textHint,
                        fontSize: 12.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: AppTheme.textPrimary,
      ),
    );
  }

  Widget _buildStatusTracker(OrderStatus status) {
    int currentStep = 0;
    if (status == OrderStatus.pending) currentStep = 1;
    if (status == OrderStatus.accepted) currentStep = 2;
    if (status == OrderStatus.inProgress) currentStep = 3;
    if (status == OrderStatus.completed) currentStep = 4;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'حالة الطلب الحالية',
            style: TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStep('تم الإرسال', currentStep >= 1),
              Expanded(
                child: Divider(
                  color: currentStep >= 2 ? AppTheme.primary : AppTheme.border,
                  thickness: 2,
                ),
              ),
              _buildStep('تم القبول', currentStep >= 2),
              Expanded(
                child: Divider(
                  color: currentStep >= 3 ? AppTheme.primary : AppTheme.border,
                  thickness: 2,
                ),
              ),
              _buildStep('قيد التنفيذ', currentStep >= 3),
              Expanded(
                child: Divider(
                  color: currentStep >= 4 ? AppTheme.primary : AppTheme.border,
                  thickness: 2,
                ),
              ),
              _buildStep('مكتمل', currentStep >= 4),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String label, bool isActive) {
    return Column(
      children: [
        CircleAvatar(
          radius: 12.r,
          backgroundColor: isActive ? AppTheme.primary : AppTheme.border,
          child: isActive
              ? Icon(Icons.check, color: AppTheme.surface, size: 14.r)
              : null,
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: isActive ? AppTheme.primary : AppTheme.textHint,
          ),
        ),
      ],
    );
  }

  Widget _buildServiceBox() {
    final orderCode = order.id.length >= 4
        ? order.id.substring(0, 4).toUpperCase()
        : order.id.toUpperCase();
    final estimatedPrice = order.quotedPrice ?? order.finalPrice ?? 0;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '#ORD-$orderCode',
              style: TextStyle(
                color: Colors.orange.shade800,
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            order.title ?? 'طلب خدمة',
            style: TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            order.description,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.sp),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.payment,
                            size: 16.r,
                            color: AppTheme.textHint,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'السعر المقدر',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppTheme.textHint,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '${estimatedPrice.toStringAsFixed(0)} ر.س',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 16.r,
                            color: AppTheme.textHint,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'التاريخ',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppTheme.textHint,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        order.createdAt.toLocal().toString().split(' ')[0],
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCraftsmanBox() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.craftsmanName ?? 'حرفي',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      'حرفي',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              if (order.craftsmanAvatarUrl != null)
                CircleAvatar(
                  radius: 24.r,
                  backgroundImage: NetworkImage(order.craftsmanAvatarUrl!),
                )
              else
                CircleAvatar(radius: 24.r, child: Icon(Icons.person)),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.call, size: 18.r),
                  label: const Text('اتصال'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: AppTheme.surface,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.chat_bubble_outline, size: 18.r),
                  label: const Text('محادثة'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primary,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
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

