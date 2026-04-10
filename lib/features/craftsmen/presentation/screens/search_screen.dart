import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/features/craftsmen/presentation/providers/search_filter_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final FormGroup form;
  
  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(searchFilterProvider).searchQuery;
    form = FormGroup({
      'search_query': FormControl<String>(value: initialQuery),
    });
  }

  final List<double> _ratings = [5.0, 4.0, 3.0, 0.0];

  @override
  Widget build(BuildContext context) {
    final activeCraftsState = ref.watch(activeCraftsProvider);
    final filterState = ref.watch(searchFilterProvider);
    final citiesState = ref.watch(citiesProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: const SizedBox(),
        title: Text(
          'البحث والفلترة',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.arrow_forward_rounded,
              color: AppTheme.textPrimary,
              size: 24.r,
            ),
            onPressed: () => context.pop(),
          ),
        ],
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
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
                      suffixIcon: Icon(
                        Icons.search_rounded,
                        color: AppTheme.primary,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 14.h,
                        horizontal: 16.w,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'التخصص',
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
                              ref
                                  .read(searchFilterProvider.notifier)
                                  .setCraftId(null);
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
                              color: isSelected
                                  ? Colors.orange
                                  : AppTheme.surface,
                              borderRadius: BorderRadius.circular(24.r),
                            ),
                            child: Text(
                              craft.name,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : AppTheme.textPrimary,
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
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, s) => const Text('خطأ في تحميل التخصصات'),
                ),
                SizedBox(height: 24.h),
                Text(
                  'المدينة',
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
                            child: Text(
                              value,
                              style: TextStyle(fontSize: 14.sp),
                            ),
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
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppTheme.textHint,
                            ),
                          ),
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppTheme.textSecondary,
                          ),
                          items: items,
                          onChanged: (val) {
                            ref
                                .read(searchFilterProvider.notifier)
                                .setCity(val);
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
                    error: (e, s) => const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text('خطأ', style: TextStyle(color: Colors.red)),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'التقييم',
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
                        ? 'الكل'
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
                            color: isSelected
                                ? AppTheme.primary
                                : AppTheme.border,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          label,
                          style: TextStyle(
                            color: isSelected
                                ? AppTheme.primary
                                : AppTheme.textPrimary,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 32.h),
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
                          ref
                              .read(searchFilterProvider.notifier)
                              .toggleAvailable(val);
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
                          ref
                              .read(searchFilterProvider.notifier)
                              .toggleVerified(val);
                        },
                        title: Text(
                          'حرفيين موثقين فقط',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        secondary: Icon(
                          Icons.verified_rounded,
                          color: Colors.orange,
                        ),
                        activeThumbColor: AppTheme.primary,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 4.h,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 48.h),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        ref.read(searchFilterProvider.notifier).reset();
                        form.control('search_query').value = null;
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
                        onPressed: () {
                          ref.read(searchFilterProvider.notifier).setSearchQuery(
                            form.control('search_query').value as String?,
                          );
                          context.pop();
                        },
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
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
