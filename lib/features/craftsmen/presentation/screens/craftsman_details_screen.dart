import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import '../../domain/entities/craftsman_summary_entity.dart';
import '../providers/craftsmen_provider.dart';
import '../providers/craftsman_details_providers.dart';

class CraftsmanDetailsScreen extends ConsumerWidget {
  final String id;

  const CraftsmanDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Fetch basic details
    final craftsmenAsync = ref.watch(craftsmenProvider());

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('تفاصيل الحرفي'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: craftsmenAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48.r, color: AppTheme.danger),
              SizedBox(height: 16.h),
              Text(
                'حدث خطأ في تحميل البيانات\n$error',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () => ref.invalidate(craftsmenProvider()),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
        data: (craftsmen) {
          final craftsman = craftsmen.firstWhere(
            (c) => c.id == id,
            orElse: () => const CraftsmanSummaryEntity(
              id: '',
              userId: '',
              fullName: 'غير معروف',
              city: 'غير محدد',
              priceStarts: 0.0,
              avgRating: 0.0,
              totalReviews: 0,
              bio: '',
            ), // Safe fallback
          );

          if (craftsman.id.isEmpty) {
            return const Center(child: Text('لم يتم العثور على الحرفي.'));
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context, craftsman)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'نبذة عني',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        craftsman.bio ?? 'لا توجد نبذة عن الحرفي بعد.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Add call feature
                          },
                          icon: const Icon(Icons.call),
                          label: const Text('اتصال'),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Navigate to new order screen
                          },
                          icon: const Icon(Icons.add_task),
                          label: const Text('طلب خدمة'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 24.h)),
              _buildPortfolioSection(context, ref, id),
              SliverToBoxAdapter(child: SizedBox(height: 24.h)),
              _buildReviewsSection(context, ref, id),
              SliverToBoxAdapter(
                child: SizedBox(height: 48.h), // Bottom padding
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, CraftsmanSummaryEntity craftsman) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(16.r),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50.r,
            backgroundImage: craftsman.avatarUrl != null
                ? NetworkImage(craftsman.avatarUrl!)
                : null,
            child: craftsman.avatarUrl == null
                ? Icon(Icons.person, size: 50.r, color: Colors.grey)
                : null,
          ),
          SizedBox(height: 16.h),
          Text(
            craftsman.fullName,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, color: Colors.amber, size: 20.r),
              SizedBox(width: 4.w),
              Text(
                '${craftsman.avgRating.toStringAsFixed(1)} (${craftsman.totalReviews} تقييم)',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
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

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              'معرض الأعمال',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16.h),
          portfolioAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('خطأ في تحميل الأعمال')),
            data: (items) {
              if (items.isEmpty) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    'لم يقم الحرفي بإضافة أعمال بعد.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                );
              }
              return SizedBox(
                height: 150.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  separatorBuilder: (context, index) => SizedBox(width: 16.w),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      width: 150.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        image: DecorationImage(
                          image: NetworkImage(item.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                      alignment: Alignment.bottomRight,
                      child: Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(12.r),
                          ),
                        ),
                        width: double.infinity,
                        child: Text(
                          item.description ?? 'بدون عنوان',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsSection(
    BuildContext context,
    WidgetRef ref,
    String craftsmanId,
  ) {
    final reviewsAsync = ref.watch(craftsmanReviewsProvider(craftsmanId));

    return reviewsAsync.when(
      loading: () => const SliverToBoxAdapter(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => const SliverToBoxAdapter(
        child: Center(child: Text('خطأ في تحميل التقييمات')),
      ),
      data: (reviews) {
        return SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'التقييمات',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              if (reviews.isEmpty)
                Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Text(
                    'لا توجد تقييمات بعد.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(16.r),
                  itemCount: reviews.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final review = reviews[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        radius: 20.r,
                        backgroundImage: review.customerAvatarUrl != null
                            ? NetworkImage(review.customerAvatarUrl!)
                            : null,
                        child: review.customerAvatarUrl == null
                            ? const Icon(Icons.person)
                            : null,
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              review.customerName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            children: List.generate(5, (starIndex) {
                              return Icon(
                                starIndex < review.rating
                                    ? Icons.star
                                    : Icons.star_border,
                                color: Colors.amber,
                                size: 16.r,
                              );
                            }),
                          ),
                        ],
                      ),
                      subtitle: review.comment != null
                          ? Text(review.comment!)
                          : null,
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
