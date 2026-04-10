import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:harafi/features/craftsmen/presentation/providers/craftsmen_provider.dart';
import '../../providers/customer/new_order_form_provider.dart';
import 'package:harafi/core/enums/service_type_enum.dart';

class NewOrderScreen extends ConsumerWidget {
  final String craftsmanId;
  const NewOrderScreen({super.key, required this.craftsmanId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final craftsmenState = ref.watch(craftsmenProvider(craftId: null));
    final form = ref.watch(newOrderFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          'طلب خدمة جديد',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: ReactiveFormConsumer(
            builder: (context, formGroup, child) {
              return AppButton(
                text: 'إرسال الطلب',

                onPressed: () {
                  if (formGroup.valid) {
                    // TODO: Dispatch order data to provider
                  } else {
                    formGroup.markAllAsTouched();
                  }
                },
              );
            },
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
                    'الحرفي المختار',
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
                          backgroundImage: craftsman.avatarUrl != null
                              ? NetworkImage(craftsman.avatarUrl!)
                              : null,
                          child: craftsman.avatarUrl == null
                              ? const Icon(Icons.person)
                              : null,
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
                                    craftsman.craftName ?? 'حرفي',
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
                    'عنوان الطلب',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppTextField<String>(
                    formControlName: 'title',
                    label: 'العنوان',
                    hint: 'مثال: إصلاح كذا وكذا',
                    validationMessages: {
                      ValidationMessage.required: (error) => 'مطلوب',
                      ValidationMessage.minLength: (error) => 'قصير جداً',
                    },
                  ),

                  SizedBox(height: 16.h),
                  Text(
                    'وصف المشكلة',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppTextField<String>(
                    formControlName: 'description',
                    label: 'الوصف',
                    hint: 'يرجى شرح التفاصيل لمساعدة الحرفي...',
                    maxLines: 4,
                    validationMessages: {
                      ValidationMessage.required: (error) =>
                          'يرجى كتابة التفاصيل',
                      ValidationMessage.minLength: (error) => 'قصير جداً',
                    },
                  ),

                  SizedBox(height: 16.h),
                  Text(
                    'نوع الخدمة المطلوبة',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: ReactiveDropdownField<ServiceType>(
                      formControlName: 'service_type',
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      isExpanded: true,
                      icon: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppTheme.textHint,
                      ),
                      hint: Text(
                        'اختر نوع الخدمة',
                        style: TextStyle(
                          color: AppTheme.textHint,
                          fontSize: 14.sp,
                        ),
                      ),
                      items: ServiceType.values.map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type.label),
                        );
                      }).toList(),
                    ),
                  ),

                  SizedBox(height: 16.h),
                  Text(
                    'ملاحظات إضافية',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  AppTextField<String>(
                    formControlName: 'notes',
                    label: 'ملاحظات',
                    hint: 'أي تفاصيل أخرى تود إضافتها (اختياري)...',
                    maxLines: 2,
                    validationMessages: {
                      ValidationMessage.maxLength: (error) => 'طويل جداً',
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
                            'سيتم إرسال هذا الطلب إلى الحرفي مباشرة، سيقوم الحرفي بمراجعة الطلب والتواصل معك لتأكيد الموعد أو طلب تفاصيل إضافية.',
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
            const Center(child: Text('خطأ في تحميل البيانات')),
      ),
    );
  }
}

