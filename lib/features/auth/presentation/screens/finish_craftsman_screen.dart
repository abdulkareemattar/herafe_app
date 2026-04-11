import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/complete_craftsman_profile_provider.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:harafi/features/auth/presentation/providers/finish_craftsman_form_provider.dart';

class CompleteCraftsmanProfileScreen extends ConsumerWidget {
  const CompleteCraftsmanProfileScreen({super.key});

  Future<void> _pickPortfolioImages(FormGroup formGroup) async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles.isNotEmpty) {
      final currentList = List<File>.from(
        formGroup.control('portfolio_images').value as List<File>? ?? [],
      );
      currentList.addAll(pickedFiles.map((xFile) => File(xFile.path)));
      formGroup.control('portfolio_images').value = currentList;
    }
  }

  void _removePortfolioImage(FormGroup formGroup, int index) {
    final currentList = List<File>.from(
      formGroup.control('portfolio_images').value as List<File>? ?? [],
    );
    currentList.removeAt(index);
    formGroup.control('portfolio_images').value = currentList;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final state = ref.watch(completeCraftsmanProfileProvider);
    final form = ref.watch(finishCraftsmanFormProvider);
    final craftsState = ref.watch(activeCraftsProvider);

    ref.listen(completeCraftsmanProfileProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(loc.completeProfileTitle),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(24.r),
                    child: Icon(
                      Icons.handyman_rounded,
                      size: 64.r,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'طھظپط§طµظٹظ„ ط§ظ„ط¹ظ…ظ„ ظƒط­ط±ظپظٹ',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  'ظٹط±ط¬ظ‰ ظ…ظ„ط، طھظپط§طµظٹظ„ ظ…ظ‡ظ†طھظƒ ظ„ظƒظٹ ظٹط³ظ‡ظ„ ط¹ظ„ظ‰ ط§ظ„ط¹ظ…ظ„ط§ط، ط¥ظٹط¬ط§ط¯ظƒ.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),

                Text(
                  'ط§ط®طھط± ط§ظ„ط­ط±ظپط©',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: craftsState.when(
                    data: (crafts) {
                      return ReactiveDropdownField<int>(
                        formControlName: 'craft_id',
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        ),
                        hint: const Text(
                          'ط§ط®طھط± ظ…ظ‡ظ†طھظƒ ط§ظ„ط£ط³ط§ط³ظٹط©',
                          style: TextStyle(color: AppTheme.textHint),
                        ),
                        items: crafts.map((craft) {
                          return DropdownMenuItem<int>(
                            value: craft.id,
                            child: Text(craft.name),
                          );
                        }).toList(),
                      );
                    },
                    loading: () => const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, _) => const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        'طھط¹ط°ط± طھط­ظ…ظٹظ„ ط§ظ„ط­ط±ظپ',
                        style: TextStyle(color: AppTheme.danger),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: AppTextField<String>(
                        formControlName: 'city',
                        label: 'ط§ظ„ظ…ط¯ظٹظ†ط©',
                        hint: 'ظ…ط«ط§ظ„: ط§ظ„ط±ظٹط§ط¶',
                        prefixIcon: const Icon(
                          Icons.location_city_rounded,
                          color: AppTheme.textHint,
                        ),
                        validationMessages: {
                          ValidationMessage.required: (error) => 'ظ…ط·ظ„ظˆط¨',
                        },
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      flex: 1,
                      child: AppTextField<int>(
                        formControlName: 'years_of_experience',
                        label: 'ط³ظ†ظˆط§طھ ط§ظ„ط®ط¨ط±ط©',
                        hint: '2',
                        keyboardType: TextInputType.number,
                        validationMessages: {
                          ValidationMessage.required: (error) => 'ظ…ط·ظ„ظˆط¨',
                          ValidationMessage.min: (error) => 'ط؛ظٹط± طµط§ظ„ط­',
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                AppTextField<double>(
                  formControlName: 'price_starts',
                  label: 'ظٹط¨ط¯ط£ ط§ظ„ط³ط¹ط± ظ…ظ† (ط±.ط³)',
                  hint: 'ظ…ط«ط§ظ„: 50',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  prefixIcon: const Icon(
                    Icons.attach_money_rounded,
                    color: AppTheme.textHint,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => 'ظ…ط·ظ„ظˆط¨',
                    ValidationMessage.min: (error) =>
                        'ط§ظ„ط³ط¹ط± ط؛ظٹط± طµط§ظ„ط­',
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'bio',
                  label: 'ظ†ط¨ط°ط© ط¹ظ†ظƒ (ط§ظ„ط³ظٹط±ط© ط§ظ„ط°ط§طھظٹط©)',
                  hint:
                      'ط§ظƒطھط¨ طھظپط§طµظٹظ„ ط¹ظ† ط®ط¨ط±ط§طھظƒ ظˆط®ط¯ظ…ط§طھظƒ...',
                  maxLines: 4,
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 50.h),
                    child: const Icon(
                      Icons.description_rounded,
                      color: AppTheme.textHint,
                    ),
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) =>
                        'ظٹط±ط¬ظ‰ ظƒطھط§ط¨ط© ظ†ط¨ط°ط© ط¹ظ†ظƒ',
                    ValidationMessage.minLength: (error) =>
                        'ظٹط¬ط¨ ط£ظ† ظ„ط§ ظٹظ‚ظ„ ط¹ظ† 10 ط£ط­ط±ظپ',
                    ValidationMessage.maxLength: (error) =>
                        'ظٹط¬ط¨ ط£ظ† ظ„ط§ ظٹطھط¬ط§ظˆط² 500 ط­ط±ظپ',
                  },
                ),
                SizedBox(height: 32.h),

                Text(
                  'ط£ط¹ظ…ط§ظ„ ط³ط§ط¨ظ‚ط© (ط§ط®طھظٹط§ط±ظٹ)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'ظ‚ظ… ط¨ط¥ط¶ط§ظپط© طµظˆط± ظ„ط¨ط¹ط¶ ط£ط¹ظ…ط§ظ„ظƒ ظ„طھط¹ط²ظٹط² ظپط±طµ ط§ط®طھظٹط§ط±ظƒ.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                SizedBox(height: 16.h),

                ReactiveValueListenableBuilder<List<File>>(
                  formControlName: 'portfolio_images',
                  builder: (context, control, child) {
                    final images = control.value ?? [];
                    return Wrap(
                      spacing: 12.w,
                      runSpacing: 12.h,
                      children: [
                        ...List.generate(images.length, (index) {
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 80.w,
                                height: 80.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  image: DecorationImage(
                                    image: FileImage(images[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -8.r,
                                right: -8.r,
                                child: GestureDetector(
                                  onTap: () =>
                                      _removePortfolioImage(form, index),
                                  child: Container(
                                    padding: EdgeInsets.all(4.r),
                                    decoration: const BoxDecoration(
                                      color: AppTheme.danger,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close_rounded,
                                      size: 16.r,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                        GestureDetector(
                          onTap: () => _pickPortfolioImages(form),
                          child: Container(
                            width: 80.w,
                            height: 80.w,
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: AppTheme.primary,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Icon(
                              Icons.add_photo_alternate_rounded,
                              color: AppTheme.primary,
                              size: 32.r,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 48.h),
                ReactiveFormConsumer(
                  builder: (context, formGroup, child) {
                    return AppButton(
                      text: loc.saveAndContinue,
                      isLoading: state.isLoading,
                      onPressed: state.isLoading
                          ? () {}
                          : () {
                              if (formGroup.control('craft_id').value == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'ط§ظ„ط±ط¬ط§ط، ط§ط®طھظٹط§ط± ط§ظ„ظ…ظ‡ظ†ط© (ط§ظ„ط­ط±ظپط©)',
                                    ),
                                    backgroundColor: AppTheme.danger,
                                  ),
                                );
                                return;
                              }

                              if (formGroup.valid) {
                                ref
                                    .read(
                                      completeCraftsmanProfileProvider.notifier,
                                    )
                                    .submitCraftsmanProfile(
                                      city:
                                          formGroup.control('city').value
                                              as String,
                                      bio:
                                          formGroup.control('bio').value
                                              as String,
                                      craftId:
                                          formGroup.control('craft_id').value
                                              as int,
                                      yearsExp: int.parse(
                                        formGroup
                                                .control('years_of_experience')
                                                .value
                                            as String,
                                      ),
                                      priceStarts: double.parse(
                                        formGroup.control('price_starts').value
                                            as String,
                                      ),
                                      portfolioImages:
                                          formGroup
                                                  .control('portfolio_images')
                                                  .value
                                              as List<File>? ??
                                          [],
                                    );
                              } else {
                                formGroup.markAllAsTouched();
                              }
                            },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
