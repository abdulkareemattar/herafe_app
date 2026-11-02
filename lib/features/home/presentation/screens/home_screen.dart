import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/craftsmen_provider.dart';
import 'package:harafi/features/home/presentation/providers/home_filters_provider.dart';
import 'package:harafi/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:harafi/shared/widgets/craftsman_card.dart';
import 'package:harafi/features/orders/presentation/providers/shared/orders_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppTheme.primary,
          onRefresh: () async {
            ref.invalidate(activeCraftsProvider);
            ref.invalidate(craftsmenProvider);
            ref.invalidate(ordersProvider);
          },
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              const _SliverHomeHeader(),
              const _SliverSearchBar(),
              const _SliverCategories(),
              _SliverSectionTitle(
                title: context.loc.topCraftsmen,
                onViewAll: () => context.push(AppRoutes.search.path),
              ),
              const _SliverTopCraftsmen(),
              SliverPadding(padding: EdgeInsets.only(bottom: 100.h)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverHomeHeader extends ConsumerWidget {
  const _SliverHomeHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.whenOrNull(authenticated: (u, _) => u);
    final firstName = _extractFirstName(user?.fullName, context.loc.guest);

    final selectedCity = ref.watch(homeCityProvider);
    final citiesState = ref.watch(citiesProvider);

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      color: AppTheme.primary,
                      size: 24.r,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${context.loc.welcomeMessage} ',
                              style: context.textTheme.titleMedium?.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            Text(
                              firstName,
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        GestureDetector(
                          onTap: () => _showCitySelector(
                            context,
                            ref,
                            citiesState,
                            selectedCity,
                          ),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: AppTheme.border.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  size: 14.sp,
                                  color: AppTheme.primary,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  selectedCity ?? context.loc.allCities,
                                  style: context.textTheme.labelMedium
                                      ?.copyWith(
                                        color: AppTheme.textPrimary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                SizedBox(width: 4.w),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 14.sp,
                                  color: AppTheme.textSecondary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _NotificationBell(),
          ],
        ),
      ),
    );
  }

  void _showCitySelector(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<String>> citiesState,
    String? selectedCity,
  ) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.loc.cityLabel,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              citiesState.when(
                data: (cities) {
                  return Wrap(
                    spacing: 8.w,
                    runSpacing: 12.h,
                    children: [
                      _CityChip(
                        label: context.loc.allCities,
                        isSelected: selectedCity == null,
                        onTap: () {
                          ref.read(homeCityProvider.notifier).setCity(null);
                          context.pop();
                        },
                      ),
                      ...cities.map((city) {
                        return _CityChip(
                          label: city,
                          isSelected: selectedCity == city,
                          onTap: () {
                            ref.read(homeCityProvider.notifier).setCity(city);
                            context.pop();
                          },
                        );
                      }),
                    ],
                  );
                },
                loading: () => LoadingWidget(height: 100.h),
                error: (e, _) => Text(
                  context.loc.failedToLoadCities,
                  style: const TextStyle(color: AppTheme.danger),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _extractFirstName(String? fullName, String fallback) {
    final cleaned = (fullName ?? '').replaceAll(RegExp(r'\?+'), '').trim();
    if (cleaned.isEmpty) return fallback;

    final words = cleaned.split(RegExp(r'\s+'));
    if (words.isEmpty) return fallback;

    return words.first.trim().isEmpty ? fallback : words.first.trim();
  }
}

class _CityChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CityChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: context.textTheme.labelLarge?.copyWith(
            color: isSelected ? Colors.white : AppTheme.textPrimary,
            fontWeight: isSelected ? FontWeight.bold : null,
          ),
        ),
      ),
    );
  }
}

class _NotificationBell extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: AppTheme.textPrimary,
              size: 24.r,
            ),
            onPressed: () => context.push(AppRoutes.notifications.path),
          ),
        ),
        Consumer(
          builder: (context, ref, child) {
            final notifsAsync = ref.watch(notificationsProvider);
            final unreadCount = notifsAsync.maybeWhen(
              data: (notifications) =>
                  notifications.where((n) => !n.isRead).length,
              orElse: () => 0,
            );

            if (unreadCount == 0) return const SizedBox.shrink();

            return Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: EdgeInsets.all(4.r),
                decoration: BoxDecoration(
                  color: AppTheme.danger,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.surface, width: 2),
                ),
                child: Text(
                  unreadCount > 9 ? '+9' : unreadCount.toString(),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 9.sp,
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
    );
  }
}

class _SliverSearchBar extends StatelessWidget {
  const _SliverSearchBar();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        child: GestureDetector(
          onTap: () => context.push(AppRoutes.search.path),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: AppTheme.textSecondary,
                  size: 22.r,
                ),
                SizedBox(width: 12.w),
                Text(
                  context.loc.searchCraftsmanOrSpecialty,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textHint,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    color: AppTheme.primary,
                    size: 16.r,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SliverCategories extends ConsumerWidget {
  const _SliverCategories();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeCrafts = ref.watch(activeCraftsProvider);
    final selectedCraft = ref.watch(homeCraftProvider);

    return SliverToBoxAdapter(
      child: activeCrafts.when(
        data: (crafts) {
          if (crafts.isEmpty) return const SizedBox.shrink();

          return SizedBox(
            height: 48.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: crafts.length + 1,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                if (index == 0) {
                  final isSelected = selectedCraft == null;
                  return _CategoryChip(
                    label: context.loc.all,
                    isSelected: isSelected,
                    onTap: () =>
                        ref.read(homeCraftProvider.notifier).setCraft(null),
                  );
                }

                final craft = crafts[index - 1];
                final isSelected = selectedCraft == craft.id;
                return _CategoryChip(
                  label: craft.name,
                  isSelected: isSelected,
                  onTap: () =>
                      ref.read(homeCraftProvider.notifier).setCraft(craft.id),
                );
              },
            ),
          );
        },
        loading: () => SizedBox(
          height: 48.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (context, index) => SizedBox(width: 12.w),
            itemBuilder: (context, index) =>
                LoadingWidget(width: 100.w, height: 48.h),
          ),
        ),
        error: (_, _) => const SizedBox.shrink(),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? AppTheme.primary
                : AppTheme.border.withValues(alpha: 0.5),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: context.textTheme.labelLarge?.copyWith(
              color: isSelected ? Colors.white : AppTheme.textPrimary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _SliverSectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const _SliverSectionTitle({required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 16.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: onViewAll,
              child: Text(
                context.loc.viewAll,
                style: context.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliverTopCraftsmen extends ConsumerWidget {
  const _SliverTopCraftsmen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(homeCityProvider);
    final selectedCraft = ref.watch(homeCraftProvider);

    final craftsmenState = ref.watch(
      craftsmenProvider(craftId: selectedCraft, city: selectedCity),
    );

    return craftsmenState.when(
      data: (craftsmen) {
        final topCraftsmen = craftsmen.take(6).toList();

        if (topCraftsmen.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(32.r),
              child: Center(
                child: Text(
                  context.loc.noMatchingCraftsmen,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              final craftsman = topCraftsmen[index];
              return CraftsmanCard(
                craftsman: craftsman,
                mode: CraftsmanCardMode.grid,
                onTap: () => context.push(
                  AppRoutes.craftsmanDetails.path.replaceFirst(
                    ':id',
                    craftsman.id,
                  ),
                  extra: craftsman,
                ),
              );
            }, childCount: topCraftsmen.length),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 16.w,
              childAspectRatio: 0.60,
            ),
          ),
        );
      },
      loading: () => SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) =>
                LoadingWidget(height: double.infinity, width: double.infinity),
            childCount: 4,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16.w,
            childAspectRatio: 0.60,
          ),
        ),
      ),
      error: (e, _) => SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(32.r),
          child: Center(
            child: Text(
              context.loc.errorLoadingData,
              style: const TextStyle(color: AppTheme.danger),
            ),
          ),
        ),
      ),
    );
  }
}
