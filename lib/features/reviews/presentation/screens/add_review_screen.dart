import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../providers/add_review_form_provider.dart';

class AddReviewScreen extends ConsumerWidget {
  const AddReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(addReviewFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'تقييم الحرفي',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: AppTheme.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: ReactiveForm(
          formGroup: form,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 30.r,
                      backgroundImage: const NetworkImage(
                        'https://i.pravatar.cc/150?u=a042581f4e29026704d',
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'أحمد الخبير',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                    Text(
                      'نجارة وأثاث',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'كيف كانت تجربتك؟',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'تقييمك يساعد الآخرين في اختيار الحرفي الأفضل',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    ReactiveValueListenableBuilder<double>(
                      formControlName: 'rating',
                      builder: (context, control, child) {
                        final currentRating = control.value ?? 5.0;
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            return IconButton(
                              icon: Icon(
                                index < currentRating
                                    ? Icons.star_rounded
                                    : Icons.star_border_rounded,
                                color: Colors.orange,
                                size: 36.r,
                              ),
                              onPressed: () {
                                control.value = (index + 1).toDouble();
                              },
                            );
                          }),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'تعليقك',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              AppTextField<String>(
                formControlName: 'comment',
                label: 'التعليق',
                hint: 'أخبرنا المزيد عن جودة العمل، المواعيد، والتعامل...',
                maxLines: 4,
                validationMessages: {
                  ValidationMessage.required: (error) => 'يرجى كتابة تعليق',
                  ValidationMessage.minLength: (error) => 'قصير جداً',
                  ValidationMessage.maxLength: (error) => 'طويل جداً',
                },
              ),
              SizedBox(height: 24.h),
              ReactiveFormConsumer(
                builder: (context, formGroup, child) {
                  return AppButton(
                    text: 'إرسال التقييم',
                    onPressed: () {
                      if (formGroup.valid) {
                        // TODO: Submit review to Supabase
                        Navigator.pop(context);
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
    );
  }
}
