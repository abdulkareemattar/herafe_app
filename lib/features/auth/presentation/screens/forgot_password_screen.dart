import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../core/theme/app_theme.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';
import '../providers/forgot_password_form_provider.dart';

class ForgotPasswordScreen extends ConsumerWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final form = ref.watch(forgotPasswordFormProvider);

    // Listen to auth state to show success/error snackbars
    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('❌ [UI Error] Forgot Password Screen: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
        unauthenticated: (_) {
          // If we successfully reset and are unauthenticated (which is the default onSuccess)
          // Also verify it transitioned from loading so we don't show snackbar on load
          if (previous?.maybeMap(loading: (_) => true, orElse: () => false) ==
              true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'تم إرسال رابط إعادة تعيين كلمة المرور بنجاح! تحقق من بريدك.',
                ),
                backgroundColor: AppTheme.success,
              ),
            );
            context.pop(); // Go back to login screen
          }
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
      appBar: AppBar(
        title: const Text('استعادة كلمة المرور'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.lock_reset_outlined,
                  size: 100.r,
                  color: AppTheme.primary,
                ),
                SizedBox(height: 32.h),
                Text(
                  'نسيت كلمة المرور؟',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'أدخل بريدك الإلكتروني أدناه، وسنقوم بإرسال رابط لتعيين كلمة مرور جديدة.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 48.h),
                AppTextField(
                  formControlName: 'email',
                  label: 'البريد الإلكتروني',
                  hint: 'example@domain.com',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validationMessages: {
                    ValidationMessage.required: (error) =>
                        'البريد الإلكتروني مطلوب',
                    ValidationMessage.email: (error) =>
                        'يرجى إدخال بريد إلكتروني صالح',
                  },
                ),
                SizedBox(height: 32.h),
                ReactiveFormConsumer(
                  builder: (context, formGroup, child) {
                    return AppButton(
                      text: 'إرسال رابط الاستعادة',
                      isLoading: isLoading,
                      onPressed: isLoading
                          ? () {}
                          : () {
                              FocusScope.of(context).unfocus();
                              if (formGroup.valid) {
                                ref
                                    .read(authProvider.notifier)
                                    .resetPassword(
                                      formGroup.control('email').value
                                          as String,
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
