import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import '../../domain/entities/craftsman_summary_entity.dart';
import '../providers/craftsmen_provider.dart';
import '../providers/craftsman_details_providers.dart';

class CraftsmanDetailsScreen extends ConsumerWidget {
  final String id;
  final dynamic craftsmanData;

  const CraftsmanDetailsScreen({
    super.key,
    required this.id,
    this.craftsmanData,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CraftsmanSummaryEntity? passedCraftsman =
        craftsmanData as CraftsmanSummaryEntity?;

    Widget body;
    if (passedCraftsman != null) {
      body = _buildContent(context, ref, passedCraftsman);
    } else {
      final craftsmenAsync = ref.watch(craftsmenProvider());

      body = craftsmenAsync.when(
        loading: () =>
            Center(child: CircularProgressIndicator(color: AppTheme.primary)),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48.r, color: AppTheme.danger),
              SizedBox(height: 16.h),
              Text(
                '${context.loc.errorLoadingData}\n$error',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () => ref.invalidate(craftsmenProvider()),
                child: Text(context.loc.retryBtn),
              ),
            ],
          ),
        ),
        data: (craftsmen) {
          final craftsman = craftsmen.firstWhere(
            (c) => c.id == id,
            orElse: () => CraftsmanSummaryEntity(
              id: '',
              userId: '',
              fullName: context.loc.unknownFullName,
              city: context.loc.unspecifiedCity,
              priceStarts: 0.0,
              avgRating: 0.0,
              totalReviews: 0,
              bio: '',
            ), // Safe fallback
          );

          if (craftsman.id.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_off_rounded,
                    size: 64.r,
                    color: AppTheme.textHint,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    context.loc.craftsmanNotFound,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return _buildContent(context, ref, craftsman);
        },
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(
        title: context.loc.craftsmanDetailsTitle,
      ),
      body: body,
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    CraftsmanSummaryEntity craftsman,
  ) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverToBoxAdapter(child: _buildHeader(context, craftsman)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.loc.aboutMeTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: AppTheme.border.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    (craftsman.bio != null && craftsman.bio!.isNotEmpty)
                        ? craftsman.bio!
                        : context.loc.noBioYet,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color:
                          (craftsman.bio != null && craftsman.bio!.isNotEmpty)
                          ? AppTheme.textSecondary
                          : AppTheme.textHint,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Add call feature
                    },
                    icon: Icon(Icons.call_rounded, size: 20.r),
                    label: Text(context.loc.callBtn),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.surface,
                      foregroundColor: AppTheme.primary,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                        side: const BorderSide(color: AppTheme.primary),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.push(
                        AppRoutes.newOrder.path,
                        extra: craftsman.id,
                      );
                    },
                    icon: Icon(Icons.add_task_rounded, size: 20.r),
                    label: Text(context.loc.requestServiceBtn),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        SliverToBoxAdapter(child: _buildPortfolioSection(context, ref, id)),
        SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        SliverToBoxAdapter(child: _buildReviewsSection(context, ref, id)),
        SliverToBoxAdapter(child: SizedBox(height: 48.h)),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, CraftsmanSummaryEntity craftsman) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.primary.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: CircleAvatar(
              radius: 48.r,
              backgroundColor: AppTheme.background,
              backgroundImage: craftsman.avatarUrl.isValidSupabaseUrl
                  ? NetworkImage(craftsman.avatarUrl!)
                  : null,
              child: craftsman.avatarUrl.isValidSupabaseUrl
                  ? null
                  : Icon(
                      Icons.person_rounded,
                      size: 48.r,
                      color: AppTheme.textHint,
                    ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            craftsman.fullName.isNotEmpty
                ? craftsman.fullName
                : context.loc.unknownFullName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          if (craftsman.craftName != null &&
              craftsman.craftName!.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                craftsman.craftName!,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star_rounded, color: Colors.amber, size: 22.r),
              SizedBox(width: 6.w),
              Text(
                craftsman.avgRating.toStringAsFixed(1),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                '(${craftsman.totalReviews} ${context.loc.reviewsTitle})',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              ),
              SizedBox(width: 16.w),
              Container(
                width: 4.w,
                height: 4.w,
                decoration: const BoxDecoration(
                  color: AppTheme.border,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 16.w),
              Icon(
                Icons.location_on_rounded,
                color: AppTheme.primary,
                size: 18.r,
              ),
              SizedBox(width: 4.w),
              Text(
                craftsman.city.isNotEmpty
                    ? craftsman.city
                    : context.loc.unspecifiedCity,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioSection(
    BuildContext context,
    WidgetRef ref,
    String craftsmanId,
  ) {
    final portfolioAsync = ref.watch(craftsmanPortfolioProvider(craftsmanId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            context.loc.portfolioTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        portfolioAsync.when(
          loading: () =>
              Center(child: CircularProgressIndicator(color: AppTheme.primary)),
          error: (err, stack) => Center(
            child: Text(
              context.loc.errorLoadingPortfolio,
              style: TextStyle(color: AppTheme.danger),
            ),
          ),
          data: (items) {
            if (items.isEmpty) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Container(
                  padding: EdgeInsets.all(24.r),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: AppTheme.border.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        color: AppTheme.textHint,
                        size: 24.r,
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        context.loc.noPortfolioYet,
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              );
            }
            return SizedBox(
              height: 160.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (context, index) => SizedBox(width: 16.w),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Container(
                    width: 160.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: item.imageUrl.isValidSupabaseUrl
                          ? DecorationImage(
                              image: NetworkImage(item.imageUrl),
                              fit: BoxFit.cover,
                            )
                          : null,
                      color: AppTheme.background,
                    ),
                    alignment: Alignment.center,
                    child: item.imageUrl.isValidSupabaseUrl
                        ? null
                        : Icon(
                            Icons.image_not_supported_rounded,
                            color: AppTheme.textHint,
                            size: 48.r,
                          ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildReviewsSection(
    BuildContext context,
    WidgetRef ref,
    String craftsmanId,
  ) {
    final reviewsAsync = ref.watch(craftsmanReviewsProvider(craftsmanId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            context.loc.reviewsTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        reviewsAsync.when(
          loading: () =>
              Center(child: CircularProgressIndicator(color: AppTheme.primary)),
          error: (err, stack) => Center(
            child: Text(
              context.loc.errorLoadingReviews,
              style: TextStyle(color: AppTheme.danger),
            ),
          ),
          data: (reviews) {
            if (reviews.isEmpty) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Container(
                  padding: EdgeInsets.all(24.r),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: AppTheme.border.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.rate_review_outlined,
                        color: AppTheme.textHint,
                        size: 24.r,
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        context.loc.noReviewsYet,
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              );
            }
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              itemCount: reviews.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final review = reviews[index];
                return Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: AppTheme.border.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: AppTheme.background,
                            backgroundImage:
                                review.customerAvatarUrl.isValidSupabaseUrl
                                ? NetworkImage(review.customerAvatarUrl!)
                                : null,
                            child: review.customerAvatarUrl.isValidSupabaseUrl
                                ? null
                                : Icon(
                                    Icons.person_rounded,
                                    size: 20.r,
                                    color: AppTheme.textHint,
                                  ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              review.customerName.isNotEmpty
                                  ? review.customerName
                                  : context.loc.guest,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimary,
                                  ),
                            ),
                          ),
                          Row(
                            children: List.generate(5, (starIndex) {
                              return Icon(
                                starIndex < review.rating
                                    ? Icons.star_rounded
                                    : Icons.star_border_rounded,
                                color: Colors.amber,
                                size: 16.r,
                              );
                            }),
                          ),
                        ],
                      ),
                      if (review.comment != null &&
                          review.comment!.isNotEmpty) ...[
                        SizedBox(height: 12.h),
                        Text(
                          review.comment!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.textSecondary,
                                height: 1.4,
                              ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
