import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';

class EmailConfirmationScreen extends ConsumerWidget {
  final String email;

  const EmailConfirmationScreen({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // Listen to auth state to handle errors or redirect if authenticated
    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('❌ [UI Error] Email Confirmation Screen: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
        // Once verified, we notify the user. The app_router will handle the redirection.
        authenticated: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم تأكيد البريد الإلكتروني بنجاح!'),
              backgroundColor: AppTheme.success,
            ),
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
                'تحقق من بريدك الإلكتروني',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
              ),
              SizedBox(height: 16.h),
              Text(
                'لقد قمنا بإرسال رابط تأكيد إلى بريدك الإلكتروني:\n$email\n\nالرجاء الضغط على الرابط لتفعيل حسابك.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
              ),
              SizedBox(height: 48.h),
              AppButton(
                text: 'تحققت من بريدي',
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
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تم إعادة إرسال الرابط.'),
                              backgroundColor: AppTheme.primary,
                            ),
                          );
                        }
                      },
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.primary,
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                child: const Text('أعد إرسال الرابط'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
