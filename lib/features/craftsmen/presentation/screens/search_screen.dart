import 'package:flutter/material.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/search_filter_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/craftsmen_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/craftsman_card.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final form = FormGroup({'search_query': FormControl<String>()});

  final List<double> _ratings = [5.0, 4.0, 3.0, 0.0];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Listen to form changes and update provider
      form.control('search_query').valueChanges.listen((value) {
        if (value != ref.read(searchFilterProvider).searchQuery) {
          ref.read(searchFilterProvider.notifier).setSearchQuery(value);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final filterState = ref.watch(searchFilterProvider);
    final craftsmenAsync = ref.watch(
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
      appBar: const SharedAppBar(
        title: 'البحث والفلترة',
      ),
      body: Column(
        children: [
          _buildSearchBar(context, ref),
          Expanded(
            child: craftsmenAsync.when(
              data: (craftsmen) {
                if (craftsmen.isEmpty) {
                  return Center(
                    child: Text(
                      'لا توجد نتائج مطابقة',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  itemCount: craftsmen.length,
                  itemBuilder: (context, index) {
                    final craftsman = craftsmen[index];
                    return CraftsmanCard(
                      craftsman: craftsman,
                      onTap: () => context.push(
                        AppRoutes.craftsmanDetails.path.replaceFirst(
                          ':id',
                          craftsman.userId,
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => LoadingListWidget(itemCount: 4, height: 120.h),
              error: (e, s) => Center(child: Text('حدث خطأ: ${e.toString()}')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            child: ReactiveForm(
              formGroup: form,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppTheme.border),
                ),
                child: ReactiveTextField(
                  formControlName: 'search_query',
                  decoration: InputDecoration(
                    hintText: 'ابحث عن حرفي...',
                    hintStyle: TextStyle(
                      color: AppTheme.textHint,
                      fontSize: 14.sp,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppTheme.textHint,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 14.h,
                      horizontal: 16.w,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          InkWell(
            onTap: () => _showFilterBottomSheet(context, ref),
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(Icons.tune_rounded, color: Colors.white, size: 24.r),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context, WidgetRef parentRef) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              child: Column(
                children: [
                  _buildBottomSheetHeader(context, ref),
                  const Divider(height: 1),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 24.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCraftsFilter(ref),
                          SizedBox(height: 24.h),
                          _buildCityFilter(ref),
                          SizedBox(height: 24.h),
                          _buildRatingFilter(ref),
                          SizedBox(height: 32.h),
                          _buildExtraFilters(ref),
                          SizedBox(height: 48.h),
                        ],
                      ),
                    ),
                  ),
                  _buildBottomSheetFooter(context, ref),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomSheetHeader(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            context.loc.filtersTitle,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: AppTheme.textSecondary),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheetFooter(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          TextButton(
            onPressed: () {
              ref.read(searchFilterProvider.notifier).reset();
              Navigator.pop(context);
            },
            child: Text(
              'إعادة تعيين',
              style: TextStyle(
                color: AppTheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
              ),
              child: Text(
                'عرض النتائج',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCraftsFilter(WidgetRef ref) {
    final activeCraftsState = ref.watch(activeCraftsProvider);
    final filterState = ref.watch(searchFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.loc.specialtyLabel,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        activeCraftsState.when(
          data: (crafts) {
            return Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: crafts.map((craft) {
                final isSelected = filterState.craftId == craft.id;
                return GestureDetector(
                  onTap: () {
                    if (isSelected) {
                      ref.read(searchFilterProvider.notifier).setCraftId(null);
                    } else {
                      ref
                          .read(searchFilterProvider.notifier)
                          .setCraftId(craft.id);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.orange : AppTheme.surface,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Text(
                      craft.name,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppTheme.textPrimary,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
          loading: () => LoadingWidget(height: 40.h),
          error: (e, s) => const Text('خطأ في تحميل التخصصات'),
        ),
      ],
    );
  }

  Widget _buildCityFilter(WidgetRef ref) {
    final citiesState = ref.watch(citiesProvider);
    final filterState = ref.watch(searchFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.loc.cityLabel,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppTheme.border),
          ),
          child: citiesState.when(
            data: (citiesList) {
              final items = [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(
                    'كل المدن',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                ...citiesList.map(
                  (String value) => DropdownMenuItem<String?>(
                    value: value,
                    child: Text(value, style: TextStyle(fontSize: 14.sp)),
                  ),
                ),
              ];

              return DropdownButtonHideUnderline(
                child: DropdownButton<String?>(
                  isExpanded: true,
                  value: citiesList.contains(filterState.city)
                      ? filterState.city
                      : null,
                  hint: Text(
                    'اختر مدينة',
                    style: TextStyle(fontSize: 14.sp, color: AppTheme.textHint),
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppTheme.textSecondary,
                  ),
                  items: items,
                  onChanged: (val) {
                    ref.read(searchFilterProvider.notifier).setCity(val);
                  },
                ),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(12.0),
              child: Center(
                child: SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
            error: (e, s) => Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                context.loc.errorText,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingFilter(WidgetRef ref) {
    final filterState = ref.watch(searchFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.loc.ratingLabel,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: _ratings.map((ratingVal) {
            final isSelected =
                filterState.minRating == ratingVal ||
                (ratingVal == 0.0 && filterState.minRating == null);
            final label = ratingVal == 0.0
                ? context.loc.all
                : '${ratingVal == 5.0 ? "5.0" : "$ratingVal+"} ★';
            return GestureDetector(
              onTap: () {
                ref
                    .read(searchFilterProvider.notifier)
                    .setMinRating(ratingVal == 0.0 ? null : ratingVal);
              },
              child: Container(
                width: (MediaQuery.of(context).size.width - 56.w) / 2,
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExtraFilters(WidgetRef ref) {
    final filterState = ref.watch(searchFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'خيارات إضافية',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppTheme.border),
          ),
          child: Column(
            children: [
              SwitchListTile(
                value: filterState.onlyAvailable,
                onChanged: (val) {
                  ref.read(searchFilterProvider.notifier).toggleAvailable(val);
                },
                title: Text(
                  'متاح فقط الآن',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                secondary: Icon(
                  Icons.event_available_rounded,
                  color: AppTheme.primary,
                ),
                activeThumbColor: AppTheme.primary,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 4.h,
                ),
              ),
              Divider(height: 1, color: AppTheme.border),
              SwitchListTile(
                value: filterState.onlyVerified,
                onChanged: (val) {
                  ref.read(searchFilterProvider.notifier).toggleVerified(val);
                },
                title: Text(
                  'حرفيين موثقين فقط',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                secondary: Icon(Icons.verified_rounded, color: Colors.orange),
                activeThumbColor: AppTheme.primary,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 4.h,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
