import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/orders/presentation/utils/order_ui_formatters.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/elapsed_timer.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/order_progress_tracker.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/order_status_badge.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/rating_stars.dart';

class OrderCardCustomer extends StatelessWidget {
  const OrderCardCustomer({
    super.key,
    required this.order,
    required this.isUpdating,
    required this.onCancelOrder,
    required this.onApproveOffer,
  });

  final OrderEntity order;
  final bool isUpdating;
  final Future<void> Function(String orderId) onCancelOrder;
  final Future<void> Function(String orderId) onApproveOffer;

  @override
  Widget build(BuildContext context) {
    final craftsmanName = order.craftsmanName ?? 'حرفي';
    final craftName = order.craftsmanCraftName ?? 'حرفة غير محددة';
    final rating = order.craftsmanAvgRating;
    final reviews = order.craftsmanTotalReviews;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border, width: 1.w),
        boxShadow: AppShadows.light,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StageBanner(status: order.status),
            SizedBox(height: 12.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Avatar(
                  imageUrl: order.craftsmanAvatarUrl,
                  fallbackText: OrderUiFormatters.firstLetter(craftsmanName),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              craftsmanName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ),
                          if (order.craftsmanVerificationStatus == 'verified')
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Icon(
                                Icons.verified_rounded,
                                color: AppColors.primary,
                                size: 15.r,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        craftName,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: AppColors.secondary,
                            size: 14.r,
                          ),
                          SizedBox(width: 3.w),
                          Text(
                            rating != null
                                ? '${rating.toStringAsFixed(1)} (${reviews ?? 0} تقييم)'
                                : 'جديد',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.textSecondary,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                OrderStatusBadge(status: order.status),
              ],
            ),
            Divider(color: AppColors.border, height: 24.h, thickness: 1.h),
            _DetailLine(
              icon: Icons.handyman_rounded,
              text: order.title?.trim().isNotEmpty == true
                  ? order.title!.trim()
                  : order.description,
              isTitle: true,
            ),
            if (order.scheduledDate != null)
              _DetailLine(
                icon: Icons.calendar_today_rounded,
                text:
                    'مطلوب: ${OrderUiFormatters.formatArabicDate(order.scheduledDate!, includeYear: true)}',
              ),
            if (order.customerNotes?.trim().isNotEmpty == true)
              _DetailLine(
                icon: Icons.note_alt_outlined,
                text: 'ملاحظاتي: ${order.customerNotes!.trim()}',
              ),
            if (order.craftsmanNotes?.trim().isNotEmpty == true)
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    width: 1.w,
                  ),
                ),
                child: Text(
                  'رد الحرفي: ${order.craftsmanNotes!.trim()}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            if (order.status == OrderStatus.inProgress)
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 10.h),
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.dangerLight,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.danger.withValues(alpha: 0.25),
                    width: 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    _PulseDot(color: AppColors.danger, size: 8.r),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        'LIVE - الحرفي يعمل الآن (بدأ منذ ${OrderUiFormatters.formatElapsed(order.updatedAt)})',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.danger,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Divider(color: AppColors.border, height: 24.h, thickness: 1.h),
            Text(
              'تتبع الطلب:',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 8.h),
            OrderProgressTracker(status: order.status),
            Divider(color: AppColors.border, height: 24.h, thickness: 1.h),
            if (order.quotedPrice != null)
              _PriceRow(
                label: 'السعر المقترح',
                value: OrderUiFormatters.formatCurrency(order.quotedPrice),
                color: AppColors.primary,
              ),
            if (order.finalPrice != null)
              _PriceRow(
                label: 'السعر النهائي',
                value: OrderUiFormatters.formatCurrency(order.finalPrice),
                color: AppColors.success,
              ),
            if (order.status == OrderStatus.completed &&
                order.finalPrice != null &&
                order.quotedPrice != null &&
                order.finalPrice! < order.quotedPrice!)
              Padding(
                padding: EdgeInsets.only(top: 6.h),
                child: Text(
                  'وفّرت ${OrderUiFormatters.formatCurrency(order.quotedPrice! - order.finalPrice!)} 🎉',
                  style: TextStyle(
                    color: AppColors.success,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  OrderUiFormatters.formatRelativeTime(order.createdAt),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                    fontFamily: 'Cairo',
                  ),
                ),
                if (order.status == OrderStatus.inProgress) ...[
                  SizedBox(width: 8.w),
                  Text(
                    '•',
                    style: TextStyle(
                      color: AppColors.textHint,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ElapsedTimer(
                    startTime: order.updatedAt,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textHint,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ],
            ),
            if (order.status == OrderStatus.pending) ...[
              SizedBox(height: 12.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: isUpdating
                      ? null
                      : () => _showCancelDialog(context, order),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: BorderSide(color: AppColors.danger, width: 1.2.w),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                  ),
                  child: Text(
                    'إلغاء الطلب',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
            if (order.status == OrderStatus.accepted) ...[
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.secondary.withValues(alpha: 0.25),
                    width: 1.w,
                  ),
                ),
                child: Text(
                  order.quotedPrice != null
                      ? 'وصل عرض السعر من الحرفي. وافق لبدء التنفيذ.'
                      : 'بانتظار إدخال السعر من الحرفي قبل بدء التنفيذ.',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isUpdating || order.quotedPrice == null
                      ? null
                      : () => _showApproveOfferDialog(context, order),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                  ),
                  child: Text(
                    '✓ موافقة وبدء التنفيذ',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
            if (order.status == OrderStatus.rejected) ...[
              SizedBox(height: 12.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push(AppRoutes.search.path),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.surface,
                  ),
                  child: Text(
                    '🔍 ابحث عن حرفي آخر',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
            if (order.status == OrderStatus.cancelled) ...[
              SizedBox(height: 12.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.pushNamed(
                    AppRoutes.newOrder.name,
                    extra: order.craftsmanId,
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: BorderSide(color: AppColors.primary, width: 1.2.w),
                  ),
                  child: Text(
                    '🔄 إعادة الطلب لنفس الحرفي',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
            if (order.status == OrderStatus.completed) ...[
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.border, width: 1.w),
                ),
                child: Column(
                  children: [
                    Text(
                      'هل أعجبك العمل؟ شاركنا تقييمك 🌟',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(height: 8.h),
                    RatingStars(
                      currentRating: 0,
                      onRated: (_) {
                        context.pushNamed(
                          AppRoutes.addReview.name,
                          pathParameters: {'id': order.craftsmanId},
                          extra: {
                            'craftsmanId': order.craftsmanId,
                            'craftsmanName': order.craftsmanName,
                            'craftName':
                                order.craftsmanCraftName ?? order.title,
                            'avatarUrl': order.craftsmanAvatarUrl,
                          },
                        );
                      },
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              context.pushNamed(
                                AppRoutes.addReview.name,
                                pathParameters: {'id': order.craftsmanId},
                                extra: {
                                  'craftsmanId': order.craftsmanId,
                                  'craftsmanName': order.craftsmanName,
                                  'craftName':
                                      order.craftsmanCraftName ?? order.title,
                                  'avatarUrl': order.craftsmanAvatarUrl,
                                },
                              );
                            },
                            child: Text(
                              '⭐ تقييم الحرفي',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => context.pushNamed(
                              AppRoutes.newOrder.name,
                              extra: order.craftsmanId,
                            ),
                            child: Text(
                              '🔄 اطلب مجدداً',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            if (order.status == OrderStatus.pending)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text(
                  '⚡ عادةً يرد الحرفيون خلال 2-4 ساعات',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showApproveOfferDialog(
    BuildContext context,
    OrderEntity order,
  ) async {
    final title = order.title?.trim().isNotEmpty == true
        ? order.title!.trim()
        : order.description;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            'تأكيد بدء التنفيذ',
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          content: Text(
            'هل توافق على عرض "$title" بسعر ${OrderUiFormatters.formatCurrency(order.quotedPrice)}؟\nبعد الموافقة يبدأ التنفيذ مباشرة.',
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.7,
              fontFamily: 'Cairo',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.surface,
              ),
              child: Text(
                'موافقة',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ],
        );
      },
    );

    if (approved == true) {
      await onApproveOffer(order.id);
    }
  }

  Future<void> _showCancelDialog(
    BuildContext context,
    OrderEntity order,
  ) async {
    final title = order.title?.trim().isNotEmpty == true
        ? order.title!.trim()
        : order.description;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            '⚠️ إلغاء الطلب',
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          content: Text(
            'هل أنت متأكد من إلغاء طلب "$title"؟\nلا يمكن التراجع عن هذا الإجراء',
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.7,
              fontFamily: 'Cairo',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: AppColors.surface,
              ),
              child: Text(
                'نعم، إلغاء',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ],
        );
      },
    );

    if (approved == true) {
      await onCancelOrder(order.id);
    }
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.imageUrl, required this.fallbackText});

  final String? imageUrl;
  final String fallbackText;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;

    return CircleAvatar(
      radius: 24.r,
      backgroundColor: AppColors.primaryLight,
      backgroundImage: hasImage ? NetworkImage(imageUrl!) : null,
      child: hasImage
          ? null
          : Text(
              fallbackText,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.icon,
    required this.text,
    this.isTitle = false,
  });

  final IconData icon;
  final String text;
  final bool isTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 14.r,
            color: isTitle ? AppColors.textPrimary : AppColors.textSecondary,
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isTitle ? 14.sp : 12.sp,
                fontWeight: isTitle ? FontWeight.w700 : FontWeight.w500,
                color: isTitle
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              fontFamily: 'Cairo',
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13.sp,
                color: color,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StageBanner extends StatelessWidget {
  const _StageBanner({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final data = _bannerData(status);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: data.background,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          if (status == OrderStatus.pending)
            _PulseDot(color: AppColors.secondary, size: 8.r)
          else if (status == OrderStatus.inProgress)
            _PulseDot(color: const Color(0xFFE65100), size: 8.r)
          else
            Icon(data.icon, size: 14.r, color: data.text),
          SizedBox(width: 6.w),
          Text(
            data.title,
            style: TextStyle(
              color: data.text,
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  _BannerData _bannerData(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return const _BannerData(
          title: '⏳ قيد الانتظار',
          icon: Icons.schedule_rounded,
          background: AppColors.secondaryLight,
          text: AppColors.secondary,
        );
      case OrderStatus.accepted:
        return const _BannerData(
          title: '✓ عرض جاهز - بانتظار موافقتك',
          icon: Icons.check_circle_rounded,
          background: AppColors.primaryLight,
          text: AppColors.primary,
        );
      case OrderStatus.inProgress:
        return const _BannerData(
          title: '🔨 جاري التنفيذ',
          icon: Icons.construction_rounded,
          background: Color(0xFFFFF3E0),
          text: Color(0xFFE65100),
        );
      case OrderStatus.completed:
        return const _BannerData(
          title: '✅ مكتمل',
          icon: Icons.task_alt_rounded,
          background: AppColors.successLight,
          text: AppColors.success,
        );
      case OrderStatus.rejected:
        return const _BannerData(
          title: '✗ مرفوض',
          icon: Icons.block_rounded,
          background: AppColors.surfaceVariant,
          text: AppColors.textSecondary,
        );
      case OrderStatus.cancelled:
        return const _BannerData(
          title: '❌ ملغي',
          icon: Icons.cancel_rounded,
          background: AppColors.dangerLight,
          text: AppColors.danger,
        );
    }
  }
}

class _BannerData {
  const _BannerData({
    required this.title,
    required this.icon,
    required this.background,
    required this.text,
  });

  final String title;
  final IconData icon;
  final Color background;
  final Color text;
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
      duration: const Duration(milliseconds: 1100),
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
