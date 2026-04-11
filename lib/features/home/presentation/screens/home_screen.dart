import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/craftsmen_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/search_filter_provider.dart';
import 'package:harafi/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authProvider);
    final user = authState.whenOrNull(
      authenticated: (u, profileCompleted) => u,
    );

    final firstName = user?.fullName?.split(' ').first ?? l10n.guest;
    final activeCrafts = ref.watch(activeCraftsProvider);
    final citiesState = ref.watch(citiesProvider);
    final filterState = ref.watch(searchFilterProvider);
    final craftsmenState = ref.watch(
      craftsmenProvider(
        searchQuery: filterState.searchQuery,
        craftId: filterState.craftId,
        city: filterState.city,
        minRating: filterState.minRating,
        onlyAvailable: filterState.onlyAvailable,
        onlyVerified: filterState.onlyVerified,
      ),
    );

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: AppTheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            child: Icon(
                              Icons.person_rounded,
                              color: AppTheme.primary,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${l10n.welcomeMessage} ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.textPrimary,
                                          ),
                                    ),
                                    Text(
                                      firstName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.primary,
                                          ),
                                    ),
                                    Text(
                                      ' 👋',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                  ],
                                ),
                                Text(
                                  l10n.exploreBestCraftsmen,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: AppTheme.textSecondary),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.notifications_none_rounded,
                            color: AppTheme.textPrimary,
                            size: 28.r,
                          ),
                          onPressed: () =>
                              context.push(AppRoutes.notifications.path),
                        ),
                        Consumer(
                          builder: (context, ref, child) {
                            final notifsAsync = ref.watch(
                              notificationsProvider,
                            );
                            final unreadCount = notifsAsync.maybeWhen(
                              data: (notifications) =>
                                  notifications.where((n) => !n.isRead).length,
                              orElse: () => 0,
                            );

                            if (unreadCount == 0)
                              return const SizedBox.shrink();

                            return Positioned(
                              right: 6,
                              top: 8,
                              child: Container(
                                padding: EdgeInsets.all(4.r),
                                decoration: const BoxDecoration(
                                  color: AppTheme.error,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  unreadCount > 9
                                      ? '+9'
                                      : unreadCount.toString(),
                                  style: TextStyle(
                                    color: AppTheme.surface,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                    height: 1,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Icon(
                          Icons.search_rounded,
                          color: AppTheme.textHint,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: l10n.searchCraftsmanOrSpecialty,
                            hintStyle: TextStyle(
                              color: AppTheme.textHint,
                              fontSize: 14.sp,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 14.h,
                            ),
                          ),
                          onTap: () => context.push(AppRoutes.search.path),
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
                child: activeCrafts.when(
                  data: (crafts) {
                    return Wrap(
                      spacing: 8.w,
                      runSpacing: 12.h,
                      children: [
                        GestureDetector(
                          onTap: () => ref
                              .read(searchFilterProvider.notifier)
                              .setCraftId(null),
                          child: _buildCategoryChip(
                            l10n.all,
                            filterState.craftId == null,
                          ),
                        ),
                        ...crafts.map((craft) {
                          final isSelected = filterState.craftId == craft.id;
                          return GestureDetector(
                            onTap: () => ref
                                .read(searchFilterProvider.notifier)
                                .setCraftId(craft.id),
                            child: _buildCategoryChip(craft.name, isSelected),
                          );
                        }),
                      ],
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Text(
                    l10n.errorLoadingCrafts,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0.w, 16.h, 0.w, 16.h),
                child: citiesState.when(
                  data: (citiesList) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 8.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String?>(
                                isDense: true,
                                value: filterState.city,
                                hint: Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 16.r,
                                      color: AppTheme.primary,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      l10n.allCities,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  size: 16.r,
                                  color: AppTheme.textSecondary,
                                ),
                                items: [
                                  DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text(
                                      l10n.all,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppTheme.textPrimary,
                                      ),
                                    ),
                                  ),
                                  ...citiesList.map(
                                    (city) => DropdownMenuItem<String?>(
                                      value: city,
                                      child: Text(
                                        city,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: AppTheme.textPrimary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (val) => ref
                                    .read(searchFilterProvider.notifier)
                                    .setCity(val),
                              ),
                            ),
                          ),
                          // 2. Map other cities as Chips
                          ...citiesList.take(5).map((city) {
                            // show some cities directly
                            final isSelected = filterState.city == city;
                            return GestureDetector(
                              onTap: () => ref
                                  .read(searchFilterProvider.notifier)
                                  .setCity(city),
                              child: Container(
                                margin: EdgeInsets.only(left: 8.w),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 8.h,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppTheme.primary.withValues(alpha: 0.1)
                                      : AppTheme.surface,
                                  borderRadius: BorderRadius.circular(20.r),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppTheme.primary
                                        : AppTheme.border,
                                  ),
                                ),
                                child: Text(
                                  city,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? AppTheme.primary
                                        : AppTheme.textPrimary,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (err, stack) => Center(
                    child: Text(
                      l10n.errorLoadingData,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.topCraftsmen,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        l10n.viewAll,
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            craftsmenState.when(
              data: (craftsmen) {
                if (craftsmen.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Text(l10n.noMatchingCraftsmen),
                      ),
                    ),
                  );
                }
                return SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final craftsman = craftsmen[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 8.h,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    CircleAvatar(
                                      radius: 28.r,
                                      backgroundImage:
                                          craftsman.avatarUrl != null &&
                                              craftsman.avatarUrl!.isNotEmpty
                                          ? NetworkImage(craftsman.avatarUrl!)
                                          : null,
                                      child:
                                          craftsman.avatarUrl == null ||
                                              craftsman.avatarUrl!.isEmpty
                                          ? Icon(Icons.person)
                                          : null,
                                    ),
                                    if (craftsman.isVerified)
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: CircleAvatar(
                                          radius: 10.r,
                                          backgroundColor: Colors.white,
                                          child: Icon(
                                            Icons.verified,
                                            color: Colors.green,
                                            size: 16.r,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            craftsman.fullName,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                            ),
                                          ),
                                          if (craftsman.isAvailable)
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8.w,
                                                vertical: 4.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.green.withValues(
                                                  alpha: 0.1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(4.r),
                                              ),
                                              child: Text(
                                                l10n.availableNow,
                                                style: TextStyle(
                                                  color: Colors.green,
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      SizedBox(height: 4.h),
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                              vertical: 4.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.orange.withValues(
                                                alpha: 0.1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                            ),
                                            child: Text(
                                              craftsman.craftName ??
                                                  l10n.craftsman,
                                              style: TextStyle(
                                                color: Colors.orange,
                                                fontSize: 10.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Icon(
                                            Icons.star_rounded,
                                            color: Colors.orange,
                                            size: 14.r,
                                          ),
                                          Text(
                                            craftsman.avgRating.toStringAsFixed(
                                              1,
                                            ),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 14.r,
                                  color: AppTheme.textHint,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  craftsman.city,
                                  style: TextStyle(
                                    color: AppTheme.textHint,
                                    fontSize: 12.sp,
                                  ),
                                ),
                                Spacer(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      l10n.startsFrom,
                                      style: TextStyle(
                                        color: AppTheme.textHint,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                    Text(
                                      '${craftsman.priceStarts.toInt()} ${l10n.riyal}',
                                      style: TextStyle(
                                        color: AppTheme.primary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }, childCount: craftsmen.length),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, stack) {
                // print("CRAFTSMEN ERROR: $err");
                return SliverToBoxAdapter(
                  child: Text('${l10n.errorLoadingData} $err'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary : AppTheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isSelected ? AppTheme.primary : AppTheme.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppTheme.surface : AppTheme.textPrimary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12.sp,
        ),
      ),
    );
  }
}
