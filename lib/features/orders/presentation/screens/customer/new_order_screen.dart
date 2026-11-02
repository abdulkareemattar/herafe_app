import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/app_dropdown_field.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:harafi/features/craftsmen/presentation/providers/craftsmen_provider.dart';
import '../../providers/customer/new_order_form_provider.dart';
import '../../providers/customer/create_order_provider.dart';
import 'package:harafi/core/enums/service_type_enum.dart';
import 'package:go_router/go_router.dart';

//toDo: اذا بدنا نضيف انو المستخدم يقدر يرفع صور ب طلبو ف شو لازم نعدل
class NewOrderScreen extends ConsumerWidget {
  final String craftsmanId;
  const NewOrderScreen({super.key, required this.craftsmanId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<void>>(createOrderProvider, (previous, next) {
      if (!next.isLoading && next.hasError) {
        AppSnackBar.showError(context: context, message: next.error.toString());
      } else if (!next.isLoading &&
          next.hasValue &&
          previous?.isLoading == true) {
        AppSnackBar.showSuccess(
          context: context,
          message: 'تم رفع الطلب بنجاح',
        );
        context.pop();
      }
    });

    final craftsmenState = ref.watch(craftsmenProvider(craftId: null));
    final form = ref.watch(newOrderFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: SharedAppBar(
        title: context.loc.newOrderTitle,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: ReactiveForm(
            formGroup: form,
            child: ReactiveFormConsumer(
              builder: (context, formGroup, child) {
                final isLoading = ref.watch(createOrderProvider).isLoading;

                return AppButton(
                  text: context.loc.submitOrderBtn,
                  isLoading: isLoading,
                  onPressed: () {
                    if (isLoading) return;
                    if (formGroup.valid) {
                      final values = formGroup.value;
                      ref
                          .read(createOrderProvider.notifier)
                          .submitOrder(
                            craftsmanId: craftsmanId,
                            title: values['title'] as String,
                            description: values['description'] as String,
                            serviceType: values['service_type'] as ServiceType?,
                            notes: values['notes'] as String?,
                          );
                    } else {
                      formGroup.markAllAsTouched();
                    }
                  },
                );
              },
            ),
          ),
        ),
      ),
      body: craftsmenState.when(
        data: (craftsmen) {
          final craftsman = craftsmen.firstWhere(
            (c) => c.id == craftsmanId,
            orElse: () => throw Exception('Craftsman not found'),
          );

          return SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: ReactiveForm(
              formGroup: form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.loc.selectedCraftsman,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Craftsman Summary Card
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28.r,
                          backgroundImage:
                              craftsman.avatarUrl.isValidSupabaseUrl
                              ? NetworkImage(craftsman.avatarUrl!)
                              : null,
                          child: craftsman.avatarUrl.isValidSupabaseUrl
                              ? null
                              : const Icon(Icons.person),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    craftsman.fullName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.shade600,
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.white,
                                          size: 12.r,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          craftsman.avgRating.toStringAsFixed(
                                            1,
                                          ),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  Icon(
                                    Icons.handyman_rounded,
                                    color: AppTheme.primary,
                                    size: 14.r,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    craftsman.craftName ??
                                        context.loc.defaultCraftsmanName,
                                    style: TextStyle(
                                      color: AppTheme.textSecondary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Order Content
                  Text(
                    context.loc.orderTitleLabel,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppTextField<String>(
                    formControlName: 'title',
                    label: context.loc.titleInputLabel,
                    hint: context.loc.titleInputHint,
                    validationMessages: {
                      ValidationMessage.required: (error) =>
                          context.loc.validationRequired,
                      ValidationMessage.minLength: (error) =>
                          context.loc.validationTooShort,
                    },
                  ),

                  SizedBox(height: 16.h),
                  Text(
                    context.loc.issueDescriptionTitle,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppTextField<String>(
                    formControlName: 'description',
                    label: context.loc.descInputLabel,
                    hint: context.loc.descInputHint,
                    maxLines: 4,
                    validationMessages: {
                      ValidationMessage.required: (error) =>
                          context.loc.validationWriteDetails,
                      ValidationMessage.minLength: (error) =>
                          context.loc.validationTooShort,
                    },
                  ),

                  SizedBox(height: 16.h),
                  Text(
                    context.loc.serviceTypeTitle,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppDropdownField<ServiceType>(
                    formControlName: 'service_type',
                    label: context.loc.selectServiceType,
                    hint: context.loc.selectServiceType,
                    items: ServiceType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16.h),

                  AppTextField<String>(
                    formControlName: 'notes',
                    label: context.loc.notesInputLabel,
                    hint: context.loc.notesInputHint,
                    maxLines: 2,
                    validationMessages: {
                      ValidationMessage.maxLength: (error) =>
                          context.loc.validationTooLong,
                    },
                  ),

                  SizedBox(height: 24.h),
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.amber.shade200),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: Colors.amber.shade700,
                          size: 20.r,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            context.loc.orderDisclaimer,
                            style: TextStyle(
                              color: Colors.amber.shade900,
                              fontSize: 12.sp,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) =>
            Center(child: Text(context.loc.errorLoadingData)),
      ),
    );
  }
}
