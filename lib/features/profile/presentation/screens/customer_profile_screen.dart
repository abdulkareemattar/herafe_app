import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/profile/presentation/providers/customer_profile_dashboard_provider.dart';
import 'package:harafi/features/profile/presentation/screens/edit_customer_profile_screen.dart';
import 'package:harafi/features/profile/presentation/widgets/profile_menu_item.dart';
import 'package:harafi/features/profile/presentation/widgets/profile_stats_card.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';

class CustomerProfileScreen extends ConsumerWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(customerProfileDashboardProvider);
    final versionState = ref.watch(appVersionProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: profileState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => _ProfileErrorState(
          onRetry: () => ref
              .read(customerProfileDashboardProvider.notifier)
              .refreshDashboard(),
        ),
        data: (profile) {
          final appVersion = versionState.asData?.value ?? '1.0.0';

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () => ref
                .read(customerProfileDashboardProvider.notifier)
                .refreshDashboard(),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _CustomerHeader(
                      fullName: profile.fullName.trim().isEmpty
                          ? context.loc.guest
                          : profile.fullName,
                      phone: profile.phone,
                      city: profile.city,
                      avatarUrl: profile.avatarUrl,
                      memberSinceLabel: _formatMemberSince(
                        context,
                        profile.createdAt,
                      ),
                      unreadNotifications: profile.unreadNotificationsCount,
                      onEditTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const EditCustomerProfileScreen(),
                          ),
                        );
                        ref
                            .read(customerProfileDashboardProvider.notifier)
                            .refreshDashboard();
                      },
                      onNotificationsTap: () {
                        context.push(AppRoutes.notifications.path);
                      },
                    ),
                    Positioned(
                      left: 16.w,
                      right: 16.w,
                      bottom: -40.h,
                      child: _CustomerStatsRow(
                        totalOrders: profile.totalOrders,
                        completedOrders: profile.completedOrders,
                        reviewsCount: profile.reviewsCount,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 56.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        ProfileMenuItem(
                          icon: Icons.person_outline_rounded,
                          title: context.loc.profileMenuEditProfile,
                          onTap: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const EditCustomerProfileScreen(),
                              ),
                            );
                            ref
                                .read(customerProfileDashboardProvider.notifier)
                                .refreshDashboard();
                          },
                        ),
                        ProfileMenuItem(
                          icon: Icons.notifications_none_rounded,
                          title: context.loc.profileMenuNotifications,
                          badgeCount: profile.unreadNotificationsCount,
                          onTap: () =>
                              context.push(AppRoutes.notifications.path),
                        ),
                        ProfileMenuItem(
                          icon: Icons.favorite_border_rounded,
                          title: context.loc.profileMenuFavoriteCraftsmen,
                          onTap: () => AppSnackBar.showInfo(
                            context: context,
                            message: context.loc.profileComingSoon,
                          ),
                        ),
                        ProfileMenuItem(
                          icon: Icons.receipt_long_outlined,
                          title: context.loc.profileMenuOrdersHistory,
                          onTap: () => context.go(AppRoutes.orders.path),
                        ),
                        ProfileMenuItem(
                          icon: Icons.info_outline_rounded,
                          title: context.loc.profileMenuAboutApp,
                          showDivider: false,
                          onTap: () => _showAboutDialog(
                            context: context,
                            appVersion: appVersion,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: _LogoutButton(
                    onTap: () async {
                      final shouldLogout = await _showLogoutDialog(context);
                      if (shouldLogout != true) return;
                      await ref.read(authProvider.notifier).logout();
                    },
                  ),
                ),
                SizedBox(height: 18.h),
                _ProfileFooter(version: appVersion),
                SizedBox(height: 28.h),
              ],
            ),
          );
        },
      ),
    );
  }

  static String _formatMemberSince(BuildContext context, DateTime createdAt) {
    final locale = Localizations.localeOf(context).languageCode;
    final monthYear = DateFormat.yMMMM(locale).format(createdAt);
    return context.loc.profileMemberSince(monthYear);
  }

  static Future<bool?> _showLogoutDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            context.loc.profileLogoutTitle,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          content: Text(
            context.loc.profileLogoutMessage,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Cairo',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(context.loc.profileCancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                context.loc.profileConfirmLogout,
                style: const TextStyle(color: AppColors.danger),
              ),
            ),
          ],
        );
      },
    );
  }

  static void _showAboutDialog({
    required BuildContext context,
    required String appVersion,
  }) {
    showAboutDialog(
      context: context,
      applicationName: context.loc.appTitle,
      applicationVersion: appVersion,
      applicationLegalese: context.loc.profileCopyright,
    );
  }
}

class _CustomerHeader extends StatelessWidget {
  final String fullName;
  final String phone;
  final String? city;
  final String? avatarUrl;
  final String memberSinceLabel;
  final int unreadNotifications;
  final VoidCallback onEditTap;
  final VoidCallback onNotificationsTap;

  const _CustomerHeader({
    required this.fullName,
    required this.phone,
    required this.city,
    required this.avatarUrl,
    required this.memberSinceLabel,
    required this.unreadNotifications,
    required this.onEditTap,
    required this.onNotificationsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 370.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28.r)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: onNotificationsTap,
                      icon: Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.surface,
                        size: 24.r,
                      ),
                    ),
                    if (unreadNotifications > 0)
                      Positioned(
                        top: 4.h,
                        right: 4.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.danger,
                            borderRadius: BorderRadius.circular(999.r),
                          ),
                          child: Text(
                            '$unreadNotifications',
                            style: TextStyle(
                              color: AppColors.surface,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              _AvatarWithEditButton(
                fullName: fullName,
                avatarUrl: avatarUrl,
                onEditTap: onEditTap,
              ),
              SizedBox(height: 10.h),
              Text(
                fullName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.surface,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                phone,
                style: TextStyle(
                  color: AppColors.surface.withValues(alpha: 0.8),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 8.h),
              Wrap(
                spacing: 14.w,
                runSpacing: 4.h,
                alignment: WrapAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: AppColors.surface.withValues(alpha: 0.7),
                        size: 14.r,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        city?.trim().isNotEmpty == true
                            ? city!.trim()
                            : context.loc.unspecifiedCity,
                        style: TextStyle(
                          color: AppColors.surface.withValues(alpha: 0.7),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: AppColors.surface.withValues(alpha: 0.7),
                        size: 14.r,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        memberSinceLabel,
                        style: TextStyle(
                          color: AppColors.surface.withValues(alpha: 0.7),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarWithEditButton extends StatelessWidget {
  final String fullName;
  final String? avatarUrl;
  final VoidCallback onEditTap;

  const _AvatarWithEditButton({
    required this.fullName,
    required this.avatarUrl,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 120.w,
          height: 120.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surface, width: 3.w),
          ),
          child: ClipOval(
            child: (avatarUrl?.isNotEmpty == true)
                ? CachedNetworkImage(
                    imageUrl: avatarUrl!,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => _AvatarFallback(fullName: fullName),
                    errorWidget: (_, _, _) =>
                        _AvatarFallback(fullName: fullName),
                  )
                : _AvatarFallback(fullName: fullName),
          ),
        ),
        Positioned(
          left: 2.w,
          bottom: 2.h,
          child: GestureDetector(
            onTap: onEditTap,
            child: Container(
              width: 30.w,
              height: 30.h,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2.w),
              ),
              child: Icon(
                Icons.edit_rounded,
                color: AppColors.surface,
                size: 16.r,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarFallback extends StatelessWidget {
  final String fullName;

  const _AvatarFallback({required this.fullName});

  @override
  Widget build(BuildContext context) {
    final initials = _extractInitials(fullName);

    return Container(
      color: AppColors.primaryDark,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: AppColors.surface,
          fontSize: 34.sp,
          fontWeight: FontWeight.w700,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  String _extractInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || (parts.length == 1 && parts.first.isEmpty)) {
      return 'U';
    }

    if (parts.length == 1) {
      final word = parts.first;
      if (word.length < 2) return word.toUpperCase();
      return word.substring(0, 2).toUpperCase();
    }

    final first = parts[0].isNotEmpty ? parts[0][0] : '';
    final second = parts[1].isNotEmpty ? parts[1][0] : '';
    final result = '$first$second'.trim();
    return result.isEmpty ? 'U' : result.toUpperCase();
  }
}

class _CustomerStatsRow extends StatelessWidget {
  final int totalOrders;
  final int completedOrders;
  final int reviewsCount;

  const _CustomerStatsRow({
    required this.totalOrders,
    required this.completedOrders,
    required this.reviewsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ProfileStatsCard(
            value: '$totalOrders',
            label: context.loc.profileStatsTotalOrders,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: ProfileStatsCard(
            value: '$completedOrders',
            label: context.loc.profileStatsCompletedOrders,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: ProfileStatsCard(
            value: '$reviewsCount',
            label: context.loc.profileStatsMyReviews,
          ),
        ),
      ],
    );
  }
}

class _LogoutButton extends StatelessWidget {
  final VoidCallback onTap;

  const _LogoutButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.dangerLight,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: AppColors.danger,
                size: 20.r,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              context.loc.profileLogout,
              style: TextStyle(
                color: AppColors.danger,
                fontSize: 15.sp,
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

class _ProfileFooter extends StatelessWidget {
  final String version;

  const _ProfileFooter({required this.version});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${context.loc.appTitle}  v$version',
          style: TextStyle(
            color: AppColors.textHint,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          context.loc.profileCopyright,
          style: TextStyle(
            color: AppColors.textHint,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}

class _ProfileErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _ProfileErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColors.danger,
              size: 42.r,
            ),
            SizedBox(height: 12.h),
            Text(
              context.loc.profileLoadError,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 12.h),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.loc.retryBtn),
            ),
          ],
        ),
      ),
    );
  }
}
