import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:intl/intl.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';

import 'package:harafi/core/enums/status_enums.dart';
import 'package:harafi/core/enums/user_role_enums.dart' as role_enums;
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/orders/domain/entities/order_entity.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import '../../providers/shared/orders_provider.dart';

class OrderDetailScreen extends ConsumerStatefulWidget {
  final OrderEntity order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  ConsumerState<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends ConsumerState<OrderDetailScreen> {
  late TextEditingController _notesController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.order.craftsmanNotes);
    _priceController = TextEditingController(
      text: widget.order.quotedPrice?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _notesController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _updateStatus(OrderStatus newStatus) {
    final messenger = ScaffoldMessenger.of(context);
    double? price = double.tryParse(_priceController.text);

    if (newStatus == OrderStatus.accepted && (price == null || price <= 0)) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'يرجى إدخال سعر عرض صحيح قبل إرسال القبول',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 12.sp),
          ),
          backgroundColor: AppColors.danger,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ref
        .read(ordersProvider.notifier)
        .updateOrderStatus(
          widget.order.id,
          newStatus,
          quotedPrice: price,
          craftsmanNotes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authProvider).whenOrNull(authenticated: (u, _) => u);
    final isCraftsman = user?.role == role_enums.UserRole.craftsman;

    final hasActions = isCraftsman
        ? (widget.order.status == OrderStatus.pending ||
              widget.order.status == OrderStatus.inProgress)
        : (widget.order.status == OrderStatus.pending ||
              widget.order.status == OrderStatus.accepted);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9), // Softer background
      appBar: SharedAppBar(title: l10n.orderDetails, showBackButton: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          children: [
            _buildStatusBanner(widget.order.status, l10n),
            SizedBox(height: 20.h),
            _buildOrderDetailsBox(l10n),
            SizedBox(height: 20.h),
            _buildCounterpartBox(l10n),
            SizedBox(height: 20.h),
            if (widget.order.status == OrderStatus.pending && isCraftsman) ...[
              _buildOfferInputBox(l10n),
              SizedBox(height: 20.h),
            ],
            _buildAttachmentsPreview(l10n),
            SizedBox(height: 40.h),
          ],
        ),
      ),
      bottomNavigationBar: hasActions
          ? _buildActionBottomBar(l10n, isCraftsman)
          : null,
    );
  }

  Widget _buildStatusBanner(OrderStatus status, AppLocalizations l10n) {
    final color = status.color;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.inventory_2_outlined, size: 24.r, color: color),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.statusUpdate,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.sp,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  status.label(context),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailsBox(AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  "#${widget.order.id.substring(0, 8).toUpperCase()}",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  widget.order.title ?? l10n.serviceRequest,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            widget.order.description,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textSecondary,
              height: 1.6,
            ),
          ),
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFC),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: Column(
              children: [
                _buildDetailRow(
                  l10n.scheduledDate,
                  widget.order.scheduledDate != null
                      ? DateFormat(
                          'd MMMM yyyy, hh:mm a',
                          'ar',
                        ).format(widget.order.scheduledDate!)
                      : l10n.notSpecified,
                  Icons.calendar_today_outlined,
                  Colors.blueAccent,
                ),
                Divider(height: 24.h, color: Colors.grey.shade200),
                _buildDetailRow(
                  l10n.riyal,
                  widget.order.quotedPrice != null
                      ? "${widget.order.quotedPrice} ل.س"
                      : l10n.notSpecified,
                  Icons.payments_outlined,
                  AppTheme.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14.sp,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Text(
          label,
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.sp),
        ),
        SizedBox(width: 12.w),
        Icon(icon, size: 20.r, color: iconColor),
      ],
    );
  }

  Widget _buildCounterpartBox(AppLocalizations l10n) {
    final name = widget.order.customerName ?? l10n.customerRole;
    final avatar = widget.order.customerAvatarUrl;

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Row(
            children: [
              _buildModernIconButton(Icons.chat_bubble_outline, Colors.green),
              SizedBox(width: 12.w),
              _buildModernIconButton(Icons.phone_outlined, AppTheme.primary),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                l10n.customerRole,
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          CircleAvatar(
            radius: 26.r,
            backgroundColor: AppTheme.background,
            backgroundImage: avatar.isValidSupabaseUrl
                ? NetworkImage(avatar!)
                : null,
            child: avatar.isValidSupabaseUrl
                ? null
                : Icon(
                    Icons.person_outline,
                    color: AppTheme.textHint,
                    size: 28.r,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernIconButton(IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20.r),
        onPressed: () {},
      ),
    );
  }

  Widget _buildOfferInputBox(AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            l10n.offerDetails,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 16.h),
          _buildModernTextField(
            controller: _notesController,
            hint: l10n.addNotesForCustomer,
            maxLines: 3,
            icon: Icons.edit_note_rounded,
          ),
          SizedBox(height: 16.h),
          _buildModernTextField(
            controller: _priceController,
            hint: l10n.suggestedPriceInRiyal,
            keyboardType: TextInputType.number,
            icon: Icons.payments_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textAlign: TextAlign.right,
      style: TextStyle(fontSize: 14.sp, color: AppTheme.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppTheme.textHint, fontSize: 13.sp),
        filled: true,
        fillColor: const Color(0xFFF9FAFC),
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: Icon(icon, color: AppTheme.primary, size: 20.r),
        ),
        suffixIconConstraints: BoxConstraints(minWidth: 40.w),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: AppTheme.primary),
        ),
      ),
    );
  }

  Widget _buildAttachmentsPreview(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 12.h),
          child: Text(
            l10n.orderAttachments,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          reverse: true, // RTL friendly scrolling
          child: Row(
            children: List.generate(
              3,
              (index) => Container(
                width: 90.w,
                height: 90.w,
                margin: EdgeInsets.only(
                  left: 12.w,
                ), // Space on the left for RTL
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.image_outlined,
                  color: Colors.grey.shade400,
                  size: 32.r,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionBottomBar(AppLocalizations l10n, bool isCraftsman) {
    if (!isCraftsman) {
      if (widget.order.status == OrderStatus.pending) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(30.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(
            20.w,
            20.h,
            20.w,
            MediaQuery.of(context).padding.bottom + 20.h,
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _updateStatus(OrderStatus.cancelled),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: Colors.red.withValues(alpha: 0.3),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      l10n.cancelOrderBtn,
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }

      if (widget.order.status == OrderStatus.accepted) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(30.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(
            20.w,
            20.h,
            20.w,
            MediaQuery.of(context).padding.bottom + 20.h,
          ),
          child: SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () => _updateStatus(OrderStatus.inProgress),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  'موافقة وبدء التنفيذ',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ),
          ),
        );
      }

      return const SizedBox.shrink();
    }

    if (widget.order.status != OrderStatus.pending &&
        widget.order.status != OrderStatus.inProgress) {
      return const SizedBox.shrink();
    }

    final isPending = widget.order.status == OrderStatus.pending;
    final primaryBtnText = isPending ? l10n.acceptOrder : l10n.endWork;
    final nextStatus = isPending ? OrderStatus.accepted : OrderStatus.completed;
    final showSecondary = isPending;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(
        20.w,
        20.h,
        20.w,
        MediaQuery.of(context).padding.bottom + 20.h,
      ),
      child: Row(
        children: [
          if (showSecondary) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => _updateStatus(OrderStatus.rejected),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: Colors.red.withValues(alpha: 0.3),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.statusRejected,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
          ],
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => _updateStatus(nextStatus),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  primaryBtnText,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
