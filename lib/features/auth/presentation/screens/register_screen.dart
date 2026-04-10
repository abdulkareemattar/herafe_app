import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';

import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/auth/presentation/providers/register_form_provider.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';

import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  bool _obscurePassword = true;
  String _selectedRole = 'customer'; // default

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final authState = ref.watch(authProvider);
    final form = ref.watch(registerFormProvider);

    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('🚩 [UI Error] Registration Screen: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
        orElse: () {},
      );

      next.maybeMap(
        authenticated: (state) {
          if (!state.user.isActive) {
            context.goNamed(
              AppRoutes.emailConfirmation.name,
              extra: form.control('email').value as String,
            );
          } else {
            context.go(AppRoutes.home.path);
          }
        },
        orElse: () {},
      );
    });

    void onRegister() {
      if (form.valid) {
        ref
            .read(authProvider.notifier)
            .register(
              email: form.control('email').value as String,
              password: form.control('password').value as String,
              fullName: form.control('name').value as String,
              phone: form.control('phone').value as String,
              role: _selectedRole == 'craftsman'
                  ? UserRole.craftsman
                  : UserRole.customer,
            );
      } else {
        form.markAllAsTouched();
      }
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppTheme.textPrimary,
          ),
          onPressed: () => context.go(AppRoutes.login.path),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Details
                Text(
                  loc.registerTitle,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 8.h),
                Text(
                  loc.registerSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 32.h),

                // Role Selection
                Row(
                  children: [
                    Expanded(
                      child: _RoleCard(
                        title: loc.customerRole,
                        icon: Icons.person_outline_rounded,
                        isSelected: _selectedRole == 'customer',
                        onTap: () => setState(() => _selectedRole = 'customer'),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: _RoleCard(
                        title: loc.craftsmanRole,
                        icon: Icons.handyman_outlined,
                        isSelected: _selectedRole == 'craftsman',
                        onTap: () =>
                            setState(() => _selectedRole = 'craftsman'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32.h),

                // Fields
                AppTextField<String>(
                  formControlName: 'name',
                  label: loc.nameLabel,
                  hint: loc.nameHint,
                  keyboardType: TextInputType.name,
                  prefixIcon: const Icon(
                    Icons.badge_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.nameHint,
                    ValidationMessage.minLength: (error) =>
                        'يجب أن يكون الاسم 3 أحرف على الأقل',                    'weakPassword': (error) =>
                        'يجب أن تحتوي على حرف كبير، أرقام ورموز',                  },
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'phone',
                  label: loc.phoneLabel,
                  hint: loc.phoneHint,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(
                    Icons.phone_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.phoneHint,
                    'invalidPhone': (error) =>
                        'يجب أن يكون رقم الهاتف سوري ويبدأ بـ 09 (10 أرقام)',
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'email',
                  label: loc.emailLabel,
                  hint: loc.emailHint,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.emailHint,
                    ValidationMessage.email: (error) =>
                        'صيغة البريد الإلكتروني غير صحيحة',
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField<String>(
                  formControlName: 'password',
                  label: loc.passwordLabel,
                  hint: loc.passwordHint,
                  isPassword: _obscurePassword,
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppTheme.textSecondary,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppTheme.textSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => loc.passwordHint,
                    ValidationMessage.minLength: (error) =>
                        'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
                  },
                ),
                SizedBox(height: 40.h),

                // Register Button
                ReactiveFormConsumer(
                  builder: (context, formGroup, child) {
                    return AppButton(
                      text: loc.registerButton,
                      isLoading: authState.maybeMap(
                        loading: (_) => true,
                        orElse: () => false,
                      ),
                      onPressed: onRegister,
                    );
                  },
                ),
                SizedBox(height: 24.h),

                // Footer (Login link)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      loc.haveAccountQuestion,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.login.path),
                      child: Text(
                        loc.loginNow,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primary.withValues(alpha: 0.1)
              : AppTheme.surface,
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32.r,
              color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
