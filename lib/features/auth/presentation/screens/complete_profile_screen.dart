import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/complete_profile_provider.dart';
import 'package:harafi/features/auth/presentation/providers/complete_profile_form_provider.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';

class CompleteProfileScreen extends ConsumerWidget {
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final state = ref.watch(completeProfileProvider);
    final form = ref.watch(completeProfileFormProvider);

    ref.listen(completeProfileProvider, (prev, next) {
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(24.r),
                    child: Icon(
                      Icons.person_pin_rounded,
                      size: 64.r,
                      color: AppTheme.primary,
                    ),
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
                          child: _RoleCard(
                            title: loc.customerRole,
                            icon: Icons.person_outline,
                            isSelected: selectedRole == UserRole.customer,
                            onTap: () => control.value = UserRole.customer,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: _RoleCard(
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
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(loc.selectRole),
                                    backgroundColor: AppTheme.danger,
                                  ),
                                );
                                return;
                              }

                              if (formGroup.valid) {
                                final role =
                                    formGroup.control('role').value as UserRole;
                                final phone =
                                    formGroup.control('phone').value as String;
                                ref
                                    .read(completeProfileProvider.notifier)
                                    .submitProfile(role, phone);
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

// ----- LOCAL WIDGET ----- //
class _RoleCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32.r,
              color: isSelected ? AppTheme.surface : AppTheme.textSecondary,
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isSelected ? AppTheme.surface : AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Icon(
              isSelected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked,
              size: 20.r,
              color: isSelected ? AppTheme.surface : AppTheme.border,
            ),
          ],
        ),
      ),
    );
  }
}
