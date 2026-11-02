import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/extensions.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';

class EmailConfirmationScreen extends ConsumerWidget {
  final String email;

  const EmailConfirmationScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // Listen to auth state to handle errors or redirect if authenticated
    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('❌ [UI Error] Email Confirmation Screen: ${e.message}');
          AppSnackBar.showError(context: context, message: e.message);
        },
        // Once verified, we notify the user. The app_router will handle the redirection.
        authenticated: (_) {
          AppSnackBar.showSuccess(
            context: context,
            message: context.loc.emailConfirmedSuccess,
          );
        },
        orElse: () {},
      );
    });

    final isLoading = authState.maybeMap(
      loading: (_) => true,
      orElse: () => false,
    );

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.mark_email_unread_outlined,
                size: 100.r,
                color: AppTheme.primary,
              ),
              SizedBox(height: 32.h),
              Text(
                context.loc.emailConfTitle,
                textAlign: TextAlign.center,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                '${context.loc.emailConfSent}\n$email\n\n${context.loc.emailConfClick}',
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 48.h),
              AppButton(
                text: context.loc.emailConfCheckBtn,
                isLoading: isLoading,
                onPressed: () {
                  if (!isLoading) {
                    ref.read(authProvider.notifier).checkAuthStatus();
                  }
                },
              ),
              SizedBox(height: 16.h),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (email.isNotEmpty) {
                          ref
                              .read(authProvider.notifier)
                              .resendConfirmationEmail(email);
                          AppSnackBar.showSuccess(
                            context: context,
                            message: context.loc.emailResentSuccess,
                          );
                        }
                      },
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.primary,
                  textStyle: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: Text(context.loc.emailConfResendBtn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
