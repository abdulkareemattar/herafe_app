import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/reviews/presentation/providers/reviews_provider.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../providers/add_review_form_provider.dart';

class AddReviewScreen extends ConsumerWidget {
  final String craftsmanId;
  final String craftsmanName;
  final String craftName;
  final String? avatarUrl;

  const AddReviewScreen({
    super.key,
    required this.craftsmanId,
    required this.craftsmanName,
    required this.craftName,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(addReviewFormProvider);
    final submitState = ref.watch(submitReviewProvider);

    ref.listen(submitReviewProvider, (previous, next) {
      if (next.hasError) {
        final message = next.error?.toString() ?? context.loc.errorLoadingData;
        AppSnackBar.showError(context: context, message: message);
        return;
      }

      final wasLoading = previous?.isLoading ?? false;
      final completedNow = wasLoading && next.hasValue && !next.isLoading;

      if (completedNow) {
        AppSnackBar.showSuccess(
          context: context,
          message: 'تم إرسال التقييم بنجاح',
        );
        Navigator.pop(context, true);
      }
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(
        title: context.loc.rateCraftsmanTitle,
        showBackButton: true,
        backIcon: Icons.close_rounded,
        onBackPressed: () => Navigator.pop(context),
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
                      backgroundImage: avatarUrl.isValidSupabaseUrl
                          ? NetworkImage(avatarUrl!)
                          : null,
                      child: avatarUrl.isValidSupabaseUrl
                          ? null
                          : const Icon(Icons.person),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      craftsmanName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                    Text(
                      craftName,
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      context.loc.howWasExperience,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      context.loc.ratingHelpsOthers,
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
                  context.loc.yourCommentTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              AppTextField<String>(
                formControlName: 'comment',
                label: context.loc.commentInputLabel,
                hint: context.loc.commentInputHint,
                maxLines: 4,
                validationMessages: {
                  ValidationMessage.required: (error) =>
                      context.loc.validationWriteComment,
                  ValidationMessage.minLength: (error) =>
                      context.loc.validationTooShort,
                  ValidationMessage.maxLength: (error) =>
                      context.loc.validationTooLong,
                },
              ),
              SizedBox(height: 24.h),
              ReactiveFormConsumer(
                builder: (context, formGroup, child) {
                  return AppButton(
                    text: context.loc.submitReviewBtn,
                    isLoading: submitState.isLoading,
                    onPressed: () {
                      if (submitState.isLoading) return;

                      if (formGroup.valid) {
                        final rating =
                            (formGroup.control('rating').value as double?) ??
                            5.0;
                        final comment =
                            (formGroup.control('comment').value as String?) ??
                            '';

                        ref
                            .read(submitReviewProvider.notifier)
                            .submitReview(
                              craftsmanId: craftsmanId,
                              rating: rating,
                              comment: comment,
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
    );
  }
}
