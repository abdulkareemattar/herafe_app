import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/features/orders/presentation/utils/order_ui_formatters.dart';
import 'package:harafi/features/orders/presentation/widgets/craftsman/order_action_buttons.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/elapsed_timer.dart';
import 'package:harafi/features/orders/presentation/widgets/shared/order_status_badge.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderCardCraftsman extends ConsumerStatefulWidget {
  const OrderCardCraftsman({
    super.key,
    required this.order,
    required this.isUpdating,
    required this.onSubmitOffer,
    required this.onReject,
    required this.onCompleteWork,
    required this.onSaveNote,
  });

  final OrderEntity order;
  final bool isUpdating;
  final Future<void> Function(
    String orderId, {
    required double quotedPrice,
    String? note,
  })
  onSubmitOffer;
  final Future<void> Function(String orderId, {String? reason}) onReject;
  final Future<void> Function(
    String orderId, {
    required double finalPrice,
    String? note,
  })
  onCompleteWork;
  final Future<void> Function(
    String orderId, {
    required OrderStatus currentStatus,
    required String note,
  })
  onSaveNote;

  @override
  ConsumerState<OrderCardCraftsman> createState() => _OrderCardCraftsmanState();
}

class _OrderCardCraftsmanState extends ConsumerState<OrderCardCraftsman> {
  late final TextEditingController _noteController;
  late final TextEditingController _offerPriceController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: widget.order.craftsmanNotes?.trim() ?? '',
    );
    _offerPriceController = TextEditingController(
      text: widget.order.quotedPrice != null
          ? widget.order.quotedPrice!.toStringAsFixed(0)
          : '',
    );
  }

  @override
  void didUpdateWidget(covariant OrderCardCraftsman oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.order.id != widget.order.id ||
        oldWidget.order.craftsmanNotes != widget.order.craftsmanNotes) {
      _noteController.text = widget.order.craftsmanNotes?.trim() ?? '';
    }
    if (oldWidget.order.id != widget.order.id ||
        oldWidget.order.quotedPrice != widget.order.quotedPrice) {
      _offerPriceController.text = widget.order.quotedPrice != null
          ? widget.order.quotedPrice!.toStringAsFixed(0)
          : '';
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    _offerPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final customerName = order.customerName ?? 'الزبون';
    final customerPhone = order.customerPhone ?? '';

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
            _CraftsmanStageHeader(
              status: order.status,
              createdAt: order.createdAt,
            ),
            Divider(color: AppColors.border, height: 20.h, thickness: 1.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Avatar(
                  imageUrl: order.customerAvatarUrl,
                  fallbackText: OrderUiFormatters.firstLetter(customerName),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              customerName,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ),
                          OrderStatusBadge(status: order.status),
                        ],
                      ),
                      if (customerPhone.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: GestureDetector(
                            onLongPress: () {
                              Clipboard.setData(
                                ClipboardData(text: customerPhone),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'تم نسخ الرقم',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  duration: const Duration(seconds: 1),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: Text(
                              '📞 $customerPhone',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12.sp,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ),
                        ),
                      if ((order.customerWhatsapp?.trim().isNotEmpty ??
                              false) ||
                          customerPhone.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 6.h),
                          child: _WhatsappButton(
                            onPressed: () => _openWhatsApp(
                              order.customerWhatsapp ?? customerPhone,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            _DetailLine(
              icon: Icons.handyman_rounded,
              text: order.title?.trim().isNotEmpty == true
                  ? order.title!.trim()
                  : order.description,
              isTitle: true,
            ),
            if (order.serviceType != null)
              _DetailLine(
                icon: Icons.sell_outlined,
                text: 'نوع الخدمة: ${order.serviceType!.label}',
              ),
            if (order.scheduledDate != null)
              _DetailLine(
                icon: Icons.calendar_today_rounded,
                text:
                    'الموعد المطلوب: ${OrderUiFormatters.formatArabicDate(order.scheduledDate!, includeYear: true)}',
              ),
            if (order.customerNotes?.trim().isNotEmpty == true)
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.secondary.withValues(alpha: 0.35),
                    width: 1.w,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '📝 ملاحظات الزبون:',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      order.customerNotes!.trim(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                        height: 1.6,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),
            Divider(color: AppColors.border, height: 24.h, thickness: 1.h),
            if (order.quotedPrice != null)
              Text(
                '💰 السعر المقترح: ${OrderUiFormatters.formatCurrency(order.quotedPrice)}',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
            if (order.status == OrderStatus.accepted ||
                order.status == OrderStatus.inProgress) ...[
              SizedBox(height: 12.h),
              TextField(
                controller: _noteController,
                minLines: 1,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
                decoration: InputDecoration(
                  hintText: order.status == OrderStatus.accepted
                      ? 'أضف ملاحظة للزبون (اختياري)'
                      : 'ملاحظة ختامية للزبون (اختياري)',
                  hintStyle: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                    fontFamily: 'Cairo',
                  ),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: widget.isUpdating
                      ? null
                      : () => widget.onSaveNote(
                          order.id,
                          currentStatus: order.status,
                          note: _noteController.text,
                        ),
                  child: Text(
                    'حفظ الملاحظة',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
            SizedBox(height: 6.h),
            Row(
              children: [
                Text(
                  OrderUiFormatters.formatRelativeTime(order.createdAt),
                  style: TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12.sp,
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
                      color: AppColors.textHint,
                      fontSize: 12.sp,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ],
            ),
            SizedBox(height: 10.h),
            OrderActionButtons(
              status: order.status,
              isUpdating: widget.isUpdating,
              onSubmitOffer: () => _showOfferDialog(context, order),
              onReject: () => _showRejectDialog(context, order),
              onCompleteWork: () => _showCompleteDialog(context, order),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openWhatsApp(String rawPhone) async {
    final phone = OrderUiFormatters.normalizeForWhatsApp(rawPhone);
    if (phone.isEmpty) return;

    final uri = Uri.parse('https://wa.me/$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _showOfferDialog(BuildContext context, OrderEntity order) async {
    final messenger = ScaffoldMessenger.of(context);
    final priceController = TextEditingController(
      text: _offerPriceController.text,
    );
    final noteController = TextEditingController(
      text: _noteController.text.trim(),
    );

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            order.status == OrderStatus.pending
                ? 'إرسال عرض السعر'
                : 'تعديل العرض',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أدخل السعر والملاحظة للعميل قبل الانتقال للمرحلة التالية.',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 10.h),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: 'السعر المقترح',
                  suffixText: 'ل.س',
                  hintStyle: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: noteController,
                minLines: 2,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'ملاحظة للعميل (اختياري)',
                  hintStyle: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: AppColors.surface,
              ),
              child: Text(
                order.status == OrderStatus.pending
                    ? 'إرسال العرض'
                    : 'تحديث العرض',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (approved == true) {
      final parsedPrice = double.tryParse(priceController.text.trim());
      if (parsedPrice == null || parsedPrice <= 0) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'يرجى إدخال سعر مقترح صحيح',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 12.sp),
            ),
            backgroundColor: AppColors.danger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        final cleanNote = noteController.text.trim();
        _offerPriceController.text = parsedPrice.toStringAsFixed(0);
        _noteController.text = cleanNote;
        await widget.onSubmitOffer(
          order.id,
          quotedPrice: parsedPrice,
          note: cleanNote.isEmpty ? null : cleanNote,
        );
      }
    }

    priceController.dispose();
    noteController.dispose();
  }

  Future<void> _showRejectDialog(
    BuildContext context,
    OrderEntity order,
  ) async {
    final controller = TextEditingController();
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
            'رفض الطلب',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'هل تريد رفض طلب "$title"؟',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 10.h),
              TextField(
                controller: controller,
                minLines: 2,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'سبب الرفض (اختياري)...',
                  hintStyle: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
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
                'تأكيد الرفض',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (approved == true) {
      await widget.onReject(
        order.id,
        reason: controller.text.trim().isEmpty ? null : controller.text.trim(),
      );
    }

    controller.dispose();
  }

  Future<void> _showCompleteDialog(
    BuildContext context,
    OrderEntity order,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController(
      text: (order.quotedPrice ?? order.finalPrice ?? 0).toStringAsFixed(0),
    );

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            '✅ إنهاء العمل',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'هل أنهيت العمل بالكامل؟',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 10.h),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: 'السعر النهائي',
                  suffixText: 'ل.س',
                  hintStyle: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                'يمكنك تعديل السعر النهائي هنا',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12.sp,
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: AppColors.surface,
              ),
              child: Text(
                'تأكيد الإنهاء',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (approved == true) {
      final parsedPrice = double.tryParse(controller.text.trim());
      if (parsedPrice == null || parsedPrice <= 0) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'يرجى إدخال سعر نهائي صحيح',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 12.sp),
            ),
            backgroundColor: AppColors.danger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        await widget.onCompleteWork(
          order.id,
          finalPrice: parsedPrice,
          note: _noteController.text.trim().isEmpty
              ? null
              : _noteController.text.trim(),
        );
      }
    }

    controller.dispose();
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

class _WhatsappButton extends StatelessWidget {
  const _WhatsappButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999.r),
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: const Color(0xFF25D366),
          borderRadius: BorderRadius.circular(999.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.chat_rounded, color: Colors.white, size: 13.r),
            SizedBox(width: 4.w),
            Text(
              'تواصل',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11.sp,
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
                color: isTitle
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: isTitle ? FontWeight.w700 : FontWeight.w500,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CraftsmanStageHeader extends StatelessWidget {
  const _CraftsmanStageHeader({required this.status, required this.createdAt});

  final OrderStatus status;
  final DateTime createdAt;

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.pending) {
      return Row(
        children: [
          _PulseDot(color: AppColors.danger, size: 8.r),
          SizedBox(width: 6.w),
          Text(
            'طلب جديد',
            style: TextStyle(
              color: AppColors.danger,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          const Spacer(),
          Text(
            OrderUiFormatters.formatRelativeTime(createdAt),
            style: TextStyle(
              color: AppColors.textHint,
              fontSize: 12.sp,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(width: 8.w),
          const OrderStatusBadge(status: OrderStatus.pending),
        ],
      );
    }

    if (status == OrderStatus.inProgress) {
      return Row(
        children: [
          Text(
            '🔨 جاري التنفيذ',
            style: TextStyle(
              color: const Color(0xFFE65100),
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(width: 6.w),
          _PulseDot(color: AppColors.danger, size: 8.r),
          const Spacer(),
          Text(
            'بدأت منذ ${OrderUiFormatters.formatElapsed(createdAt)}',
            style: TextStyle(
              color: AppColors.textHint,
              fontSize: 12.sp,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      );
    }

    if (status == OrderStatus.accepted) {
      return Row(
        children: [
          Text(
            '✓ بانتظار موافقة العميل',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          const Spacer(),
          Text(
            OrderUiFormatters.formatRelativeTime(createdAt),
            style: TextStyle(
              color: AppColors.textHint,
              fontSize: 12.sp,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(width: 8.w),
          const OrderStatusBadge(status: OrderStatus.accepted),
        ],
      );
    }

    return Row(
      children: [
        OrderStatusBadge(status: status),
        const Spacer(),
        Text(
          OrderUiFormatters.formatRelativeTime(createdAt),
          style: TextStyle(
            color: AppColors.textHint,
            fontSize: 12.sp,
            fontFamily: 'Cairo',
          ),
        ),
      ],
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
