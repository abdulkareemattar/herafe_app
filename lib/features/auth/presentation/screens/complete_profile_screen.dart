import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/complete_profile_provider.dart';
import 'package:harafi/features/auth/presentation/providers/complete_profile_form_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/app_circle_icon.dart';
import 'package:harafi/shared/widgets/app_selectable_card.dart';
import 'package:harafi/shared/widgets/app_dropdown_field.dart';

class CompleteProfileScreen extends ConsumerWidget {
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final state = ref.watch(completeProfileProvider);
    final form = ref.watch(completeProfileFormProvider);
    final citiesState = ref.watch(citiesProvider);

    ref.listen(completeProfileProvider, (prev, next) {
      next.whenOrNull(
        error: (error, _) {
          AppSnackBar.show(
            context: context,
            message: error.toString(),
            variant: AppSnackBarVariant.error,
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 20.h),

                // Icon Header
                Center(
                  child: AppCircleIcon(
                    icon: Icons.person_pin_rounded,
                    iconSize: 64,
                  ),
                ),
                SizedBox(height: 32.h),

                // Title & Subtitle
                Text(
                  loc.completeProfileTitle,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),
                Text(
                  loc.completeProfileSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40.h),

                // Role Selection
                Text(
                  loc.selectRole,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 16.h),

                ReactiveValueListenableBuilder<UserRole>(
                  formControlName: 'role',
                  builder: (context, control, child) {
                    final selectedRole = control.value;
                    return Row(
                      children: [
                        Expanded(
                          child: AppSelectableCard(
                            title: loc.customerRole,
                            icon: Icons.person_outline,
                            isSelected: selectedRole == UserRole.customer,
                            onTap: () => control.value = UserRole.customer,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: AppSelectableCard(
                            title: loc.craftsmanRole,
                            icon: Icons.handyman_outlined,
                            isSelected: selectedRole == UserRole.craftsman,
                            onTap: () => control.value = UserRole.craftsman,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 32.h),

                // Phone Number
                AppTextField<String>(
                  formControlName: 'phone',
                  label: loc.phoneLabel,
                  hint: loc.phoneHint,
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icon(
                    Icons.phone_android_rounded,
                    size: 20.r,
                    color: AppTheme.textHint,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.phoneHint,
                    ValidationMessage.minLength: (error) =>
                        'رقم الهاتف يجب أن يكون 8 أرقام على الأقل',
                  },
                ),
                SizedBox(height: 24.h),

                // City Selection
                citiesState.when(
                  data: (cities) => AppDropdownField<String>(
                    formControlName: 'city',
                    label: loc.city,
                    hint: loc.cityHint,
                    prefixIcon: Icon(
                      Icons.location_city_rounded,
                      size: 20.r,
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
                    prefixIcon: Icon(
                      Icons.location_city_rounded,
                      size: 20.r,
                      color: AppTheme.textHint,
                    ),
                    validationMessages: {
                      ValidationMessage.required: (error) =>
                          loc.validationRequired,
                    },
                  ),
                ),
                SizedBox(height: 48.h),

                // Submit Button
                ReactiveFormConsumer(
                  builder: (context, formGroup, child) {
                    return AppButton(
                      text: loc.saveAndContinue,
                      isLoading: state.isLoading,
                      onPressed: state.isLoading
                          ? () {}
                          : () {
                              if (formGroup.control('role').value == null) {
                                AppSnackBar.show(
                                  context: context,
                                  message: loc.selectRole,
                                  variant: AppSnackBarVariant.error,
                                );
                                return;
                              }

                              if (formGroup.valid) {
                                final role =
                                    formGroup.control('role').value as UserRole;
                                final phone =
                                    formGroup.control('phone').value as String;
                                final city =
                                    formGroup.control('city').value as String;
                                ref
                                    .read(completeProfileProvider.notifier)
                                    .submitProfile(role, phone, city);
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
