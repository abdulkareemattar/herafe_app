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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: AppTheme.danger),
          );
        },
        authenticated: (user, profileCompleted) =>
            context.go(AppRoutes.home.path),
      );
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: ReactiveForm(
              formGroup: form,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo or Illustration Area
                  Icon(
                    Icons.handyman_rounded,
                    size: 80.r,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 32.h),

                  // Titles
                  Text(
                    loc.loginTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    loc.loginSubtitle,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40.h),

                  // Fields
                  AppTextField(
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
                      ValidationMessage.email: (error) => loc.emailHint,
                    },
                  ),
                  SizedBox(height: 20.h),
                  AppTextField(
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
                      ValidationMessage.minLength: (error) => loc.passwordHint,
                    },
                  ),
                  SizedBox(height: 12.h),

                  // Forgot Password
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () {
                        context.pushNamed(AppRoutes.forgotPassword.name);
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppTheme.primary,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        loc.forgotPassword,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // Login Button
                  AppButton(
                    text: loc.loginButton,
                    isLoading: authState.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    ),
                    onPressed: () => _onLogin(form),
                  ),
                  SizedBox(height: 24.h),

                  // Or Divider
                  Row(
                    children: [
                      const Expanded(child: Divider(color: AppTheme.border)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          loc.orContinueWith,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider(color: AppTheme.border)),
                    ],
                  ),
                  SizedBox(height: 24.h),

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
                  SizedBox(height: 32.h),

                  // Footer (Register link)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        loc.noAccountQuestion,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(AppRoutes.register.path),
                        child: Text(
                          loc.registerNow,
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
