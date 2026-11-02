import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';

class SharedAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SharedAppBar({
    super.key,
    required this.title,
    this.showNotifications = true,
    this.showBackButton,
    this.onBackPressed,
    this.backIcon = Icons.arrow_back_ios_new_rounded,
    this.additionalActions = const <Widget>[],
  });

  final String title;
  final bool showNotifications;
  final bool? showBackButton;
  final VoidCallback? onBackPressed;
  final IconData backIcon;
  final List<Widget> additionalActions;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    final shouldShowBack = showBackButton ?? canPop;
    var isNotificationsPage = false;
    if (showNotifications) {
      try {
        final currentPath = GoRouterState.of(context).matchedLocation;
        isNotificationsPage = currentPath == AppRoutes.notifications.path;
      } catch (_) {
        // This AppBar is also used in screens opened with Navigator.push.
        // In that case, GoRouter state may not be available in this subtree.
        isNotificationsPage = false;
      }
    }

    return AppBar(
      toolbarHeight: 64.h,
      automaticallyImplyLeading: false,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(22.r)),
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.surface, Color(0xFFF2F7FF)],
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(22.r)),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
      ),
      leadingWidth: shouldShowBack ? 64.w : 0,
      leading: shouldShowBack
          ? _AppBarIconButton(
              icon: backIcon,
              onPressed: onBackPressed ?? () => Navigator.of(context).maybePop(),
            )
          : null,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        if (showNotifications)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 10.w),
            child: _AppBarIconButton(
              icon: Icons.notifications_none_rounded,
              isActive: isNotificationsPage,
              onPressed: isNotificationsPage
                  ? null
                  : () => context.push(AppRoutes.notifications.path),
            ),
          ),
        ...additionalActions,
      ],
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({
    required this.icon,
    this.onPressed,
    this.isActive = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 10.h),
      child: Material(
        color: isActive
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(14.r),
          onTap: onPressed,
          child: Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: isActive
                    ? AppColors.primary.withValues(alpha: 0.35)
                    : AppColors.border,
              ),
            ),
            child: Icon(
              icon,
              color: isActive ? AppColors.primary : AppColors.textPrimary,
              size: 21.r,
            ),
          ),
        ),
      ),
    );
  }
}