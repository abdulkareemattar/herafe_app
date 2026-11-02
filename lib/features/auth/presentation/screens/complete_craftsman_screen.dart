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
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/app_circle_icon.dart';
import 'package:harafi/shared/widgets/app_dropdown_field.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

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
    final citiesState = ref.watch(citiesProvider);

    ref.listen(completeCraftsmanProfileProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          AppSnackBar.showError(context: context, message: error.toString());
        },
      );
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(
        title: loc.completeProfileTitle,
        showBackButton: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: AppCircleIcon(icon: Icons.handyman_rounded),
                ),
                SizedBox(height: 24.h),
                Text(
                  loc.craftsmanProfileDetails,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  loc.craftsmanProfileSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),

                craftsState.when(
                  data: (crafts) {
                    return AppDropdownField<int>(
                      formControlName: 'craft_id',
                      label: loc.selectCraft,
                      hint: loc.selectMainProfession,
                      items: crafts.map((craft) {
                        return DropdownMenuItem<int>(
                          value: craft.id,
                          child: Text(craft.name),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => LoadingWidget(height: 50.h),
                  error: (error, _) => Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      loc.errorLoadingCrafts,
                      style: const TextStyle(color: AppTheme.danger),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                SizedBox(
                  height: 100.h,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 2,
                        child: citiesState.when(
                          data: (cities) => AppDropdownField<String>(
                            formControlName: 'city',
                            label: loc.city,
                            hint: loc.cityHint,
                            prefixIcon: const Icon(
                              Icons.location_city_rounded,
                              color: AppTheme.textHint,
                            ),
                            items: cities
                                .map(
                                  (city) => DropdownMenuItem<String>(
                                    value: city,
                                    child: Text(city),
                                  ),
                                )
                                .toList(),
                            validationMessages: {
                              ValidationMessage.required: (error) =>
                                  loc.validationRequired,
                            },
                          ),
                          loading: () => LoadingWidget(height: 50.h),
                          error: (error, _) => AppTextField<String>(
                            formControlName: 'city',
                            label: loc.city,
                            hint: loc.cityHint,
                            prefixIcon: const Icon(
                              Icons.location_city_rounded,
                              color: AppTheme.textHint,
                            ),
                            validationMessages: {
                              ValidationMessage.required: (error) =>
                                  loc.validationRequired,
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        flex: 1,
                        child: AppTextField<String>(
                          formControlName: 'years_of_experience',
                          label: loc.yearsOfExperience,
                          hint: '2',
                          keyboardType: TextInputType.number,
                          validationMessages: {
                            ValidationMessage.required: (error) =>
                                loc.validationRequired,
                            ValidationMessage.pattern: (error) =>
                                loc.invalidValue,
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'price_starts',
                  label: loc.priceStartsFrom,
                  hint: loc.priceHint,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  prefixIcon: const Icon(
                    Icons.attach_money_rounded,
                    color: AppTheme.textHint,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) =>
                        loc.validationRequired,
                    ValidationMessage.pattern: (error) => loc.validPriceError,
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'bio',
                  label: loc.bio,
                  hint: loc.bioHint,
                  maxLines: 4,
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 50.h),
                    child: const Icon(
                      Icons.description_rounded,
                      color: AppTheme.textHint,
                    ),
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.bioRequired,
                    ValidationMessage.minLength: (error) => loc.bioTooShort,
                    ValidationMessage.maxLength: (error) => loc.bioTooLong,
                  },
                ),
                SizedBox(height: 32.h),

                Text(
                  loc.previousWork,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  loc.previousWorkSubtitle,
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
                                AppSnackBar.showError(
                                  context: context,
                                  message: loc.selectCraftError,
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
