import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/auth/presentation/providers/login_form_provider.dart';

import 'package:harafi/core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';

import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_snackbar.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _obscurePassword = true;

  void _onLogin(FormGroup form) {
    if (form.valid) {
      final email = form.control('email').value as String;
      final password = form.control('password').value as String;
      ref.read(authProvider.notifier).login(email.trim(), password.trim());
    } else {
      form.markAllAsTouched();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final authState = ref.watch(authProvider);
    final form = ref.watch(loginFormProvider);

    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        error: (message) {
          debugPrint('❌ [UI Error] Login Screen: $message');
          AppSnackBar.showError(context: context, message: message);
        },
        authenticated: (user, profileCompleted) =>
            context.go(AppRoutes.home.path),
      );
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg.w,
              vertical: AppSpacing.xl.h,
            ),
            child: ReactiveForm(
              formGroup: form,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo or Illustration Area
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      child: Image.asset(
                        'assets/images/app_icon.png',
                        width: 100.r,
                        height: 100.r,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl.h),

                  // Titles
                  Text(
                    loc.loginTitle,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  Text(
                    loc.loginSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSpacing.xxl.h),

                  // Fields
                  AppTextField(
                    formControlName: 'email',
                    label: loc.emailLabel,
                    hint: loc.emailHint,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: AppColors.textSecondary,
                    ),
                    validationMessages: {
                      ValidationMessage.required: (error) => loc.emailHint,
                      ValidationMessage.email: (error) => loc.emailHint,
                    },
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  AppTextField(
                    formControlName: 'password',
                    label: loc.passwordLabel,
                    hint: loc.passwordHint,
                    isPassword: _obscurePassword,
                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.textSecondary,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    validationMessages: {
                      ValidationMessage.required: (error) => loc.passwordHint,
                      ValidationMessage.minLength: (error) => loc.passwordHint,
                    },
                  ),
                  SizedBox(height: AppSpacing.xs.h),

                  // Forgot Password
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () {
                        context.pushNamed(AppRoutes.forgotPassword.name);
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(loc.forgotPassword),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl.h),

                  // Login Button
                  AppButton(
                    text: loc.loginButton,
                    isLoading: authState.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    ),
                    onPressed: () => _onLogin(form),
                  ),
                  SizedBox(height: AppSpacing.lg.h),

                  // Or Divider
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.md.w,
                        ),
                        child: Text(
                          loc.orContinueWith,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textHint,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  SizedBox(height: AppSpacing.lg.h),

                  // Social Logins
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SocialButton(
                        icon: Icons.g_mobiledata_rounded,
                        onPressed: () {
                          ref.read(authProvider.notifier).loginWithGoogle();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.xl.h),

                  // Footer (Register link)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        loc.noAccountQuestion,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(AppRoutes.register.path),
                        child: Text(loc.registerNow),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _SocialButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Icon(icon, size: 32.r, color: AppTheme.textPrimary),
      ),
    );
  }
}
