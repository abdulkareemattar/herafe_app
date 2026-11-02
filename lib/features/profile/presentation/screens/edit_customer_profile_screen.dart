import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/profile/presentation/providers/customer_profile_editor_provider.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/app_dropdown_field.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';

class EditCustomerProfileScreen extends ConsumerStatefulWidget {
  const EditCustomerProfileScreen({super.key});

  @override
  ConsumerState<EditCustomerProfileScreen> createState() =>
      _EditCustomerProfileScreenState();
}

class _EditCustomerProfileScreenState
    extends ConsumerState<EditCustomerProfileScreen> {
  final FormGroup _form = FormGroup({
    'full_name': FormControl<String>(
      validators: [Validators.required, Validators.minLength(3)],
    ),
    'phone': FormControl<String>(),
    'whatsapp': FormControl<String>(
      validators: [Validators.delegate(_whatsappValidator)],
    ),
    'city': FormControl<String>(validators: [Validators.required]),
  });

  bool _didPatchInitialValues = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editorState = ref.watch(customerProfileEditorProvider);
    final citiesState = ref.watch(citiesProvider);

    ref.listen(customerProfileEditorProvider, (previous, next) {
      final previousData = previous?.asData?.value;
      final nextData = next.asData?.value;
      if (nextData == null) return;

      if (previousData?.message != nextData.message &&
          nextData.message != CustomerProfileEditorMessage.none) {
        final message = _resolveMessage(context, nextData.message);
        AppSnackBar.show(
          context: context,
          message: message,
          variant: nextData.message == CustomerProfileEditorMessage.unknownError
              ? AppSnackBarVariant.error
              : AppSnackBarVariant.success,
        );
      }

      if (previousData?.saveSuccess != true && nextData.saveSuccess) {
        Navigator.of(context).pop();
      }

      if (previousData?.deleteSuccess != true && nextData.deleteSuccess) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }

      if (nextData.message != CustomerProfileEditorMessage.none ||
          nextData.saveSuccess ||
          nextData.deleteSuccess) {
        ref.read(customerProfileEditorProvider.notifier).clearSignals();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          context.loc.profileEditProfile,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          editorState.when(
            loading: () => Padding(
              padding: EdgeInsetsDirectional.only(end: 16.w),
              child: SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2.w,
                  color: AppColors.primary,
                ),
              ),
            ),
            error: (_, _) => const SizedBox.shrink(),
            data: (editor) => TextButton(
              onPressed: editor.isSaving ? null : () => _submit(editor),
              child: editor.isSaving
                  ? SizedBox(
                      width: 18.w,
                      height: 18.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.w,
                        color: AppColors.primary,
                      ),
                    )
                  : Text(
                      context.loc.profileSave,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: editorState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: Text(
            context.loc.profileLoadError,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
          ),
        ),
        data: (editor) {
          if (!_didPatchInitialValues) {
            _form.patchValue({
              'full_name': editor.fullName,
              'phone': editor.phone,
              'whatsapp': editor.whatsapp,
              'city': editor.city,
            });
            _didPatchInitialValues = true;
          }

          return ReactiveForm(
            formGroup: _form,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: _AvatarEditor(
                      fullName: editor.fullName,
                      avatarUrl: editor.avatarUrl,
                      isUploading: editor.isUploadingAvatar,
                      onTap: _showAvatarSourcePicker,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Center(
                    child: TextButton.icon(
                      onPressed: editor.isUploadingAvatar
                          ? null
                          : _showAvatarSourcePicker,
                      icon: Icon(
                        Icons.camera_alt_outlined,
                        color: AppColors.primary,
                        size: 18.r,
                      ),
                      label: Text(
                        context.loc.profileChangeAvatar,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  _FieldLabel(text: context.loc.nameLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'full_name',
                    textInputAction: TextInputAction.next,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          context.loc.validationRequired,
                      ValidationMessage.minLength: (_) =>
                          context.loc.nameMinLengthError,
                    },
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                    decoration: InputDecoration(hintText: context.loc.nameHint),
                  ),
                  SizedBox(height: 14.h),
                  _FieldLabel(text: context.loc.phoneLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'phone',
                    readOnly: true,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                    decoration: InputDecoration(
                      fillColor: AppColors.surfaceVariant,
                      filled: true,
                      suffixIcon: Icon(
                        Icons.lock_outline_rounded,
                        color: AppColors.textHint,
                        size: 18.r,
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    context.loc.profilePhoneHint,
                    style: TextStyle(
                      color: AppColors.textHint,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 14.h),
                  _FieldLabel(text: context.loc.profileWhatsappLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'whatsapp',
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    validationMessages: {
                      'invalidWhatsapp': (_) =>
                          context.loc.profileInvalidWhatsapp,
                    },
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                    decoration: InputDecoration(
                      hintText: context.loc.phoneHint,
                      prefixIcon: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Icon(
                          Icons.chat_bubble_outline_rounded,
                          color: const Color(0xFF16A34A),
                          size: 18.r,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    context.loc.profileWhatsappHint,
                    style: TextStyle(
                      color: AppColors.textHint,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 14.h),
                  citiesState.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (_, _) => _buildCityFallbackField(context),
                    data: (cities) => AppDropdownField<String>(
                      formControlName: 'city',
                      label: context.loc.cityLabel,
                      items: cities
                          .map(
                            (city) => DropdownMenuItem<String>(
                              value: city,
                              child: Text(city),
                            ),
                          )
                          .toList(),
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            context.loc.validationRequired,
                      },
                    ),
                  ),
                  SizedBox(height: 26.h),
                  Divider(color: AppColors.border, thickness: 1.h),
                  SizedBox(height: 8.h),
                  InkWell(
                    onTap: editor.isDeleting
                        ? null
                        : _showDeleteConfirmationDialog,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 8.h,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.danger,
                            size: 22.r,
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.loc.profileDeleteAccount,
                                  style: TextStyle(
                                    color: AppColors.danger,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  context.loc.profileDeleteWarning,
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (editor.isDeleting)
                            SizedBox(
                              width: 18.w,
                              height: 18.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.w,
                                color: AppColors.danger,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCityFallbackField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(text: context.loc.cityLabel),
        SizedBox(height: 8.h),
        ReactiveTextField<String>(
          formControlName: 'city',
          validationMessages: {
            ValidationMessage.required: (_) => context.loc.validationRequired,
          },
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
          decoration: InputDecoration(hintText: context.loc.cityHint),
        ),
      ],
    );
  }

  Future<void> _showAvatarSourcePicker() async {
    final selectedSource = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.camera_alt_outlined, size: 20.r),
                  title: Text(context.loc.profileChooseCamera),
                  onTap: () =>
                      Navigator.of(sheetContext).pop(ImageSource.camera),
                ),
                ListTile(
                  leading: Icon(Icons.photo_library_outlined, size: 20.r),
                  title: Text(context.loc.profileChooseGallery),
                  onTap: () =>
                      Navigator.of(sheetContext).pop(ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selectedSource == null) return;

    await ref
        .read(customerProfileEditorProvider.notifier)
        .pickAndUploadAvatar(selectedSource);
  }

  Future<void> _showDeleteConfirmationDialog() async {
    final deleteKeyword = context.loc.profileDeleteKeyword;
    final inputController = TextEditingController();
    final keywordValid = ValueNotifier<bool>(false);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.loc.profileDeleteAccount),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.loc.profileDeleteDialogMessage(deleteKeyword),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 10.h),
              TextField(
                controller: inputController,
                onChanged: (value) {
                  keywordValid.value = value.trim() == deleteKeyword;
                },
                decoration: InputDecoration(hintText: deleteKeyword),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.loc.profileCancel),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: keywordValid,
              builder: (_, isValid, _) {
                return TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    ref
                        .read(customerProfileEditorProvider.notifier)
                        .deactivateAccount(validDeleteKeyword: isValid);
                  },
                  child: Text(
                    context.loc.profileDeleteAction,
                    style: TextStyle(
                      color: isValid ? AppColors.danger : AppColors.textHint,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );

    inputController.dispose();
    keywordValid.dispose();
  }

  void _submit(CustomerProfileEditorState editor) {
    _form.markAllAsTouched();
    if (!_form.valid) return;

    final fullName = _form.control('full_name').value?.toString() ?? '';
    final whatsapp = _form.control('whatsapp').value?.toString() ?? '';
    final city = _form.control('city').value?.toString() ?? '';

    ref
        .read(customerProfileEditorProvider.notifier)
        .saveProfile(fullName: fullName, whatsapp: whatsapp, city: city);
  }

  static Map<String, dynamic>? _whatsappValidator(
    AbstractControl<dynamic> control,
  ) {
    final value = control.value?.toString().trim() ?? '';
    if (value.isEmpty) return null;

    final regex = RegExp(r'^(09\d{8}|\+9639\d{8})$');
    if (!regex.hasMatch(value)) {
      return {'invalidWhatsapp': true};
    }
    return null;
  }

  String _resolveMessage(
    BuildContext context,
    CustomerProfileEditorMessage message,
  ) {
    switch (message) {
      case CustomerProfileEditorMessage.invalidName:
        return context.loc.nameMinLengthError;
      case CustomerProfileEditorMessage.invalidWhatsapp:
        return context.loc.profileInvalidWhatsapp;
      case CustomerProfileEditorMessage.cityRequired:
        return context.loc.validationRequired;
      case CustomerProfileEditorMessage.avatarUpdated:
        return context.loc.profileAvatarUpdated;
      case CustomerProfileEditorMessage.profileSaved:
        return context.loc.profileSavedSuccessfully;
      case CustomerProfileEditorMessage.deleteKeywordMismatch:
        return context.loc.profileDeleteKeywordMismatch;
      case CustomerProfileEditorMessage.accountDeleted:
        return context.loc.profileAccountDeleted;
      case CustomerProfileEditorMessage.unknownError:
        return context.loc.errorLoadingData;
      case CustomerProfileEditorMessage.none:
        return '';
    }
  }
}

class _AvatarEditor extends StatelessWidget {
  final String fullName;
  final String? avatarUrl;
  final bool isUploading;
  final VoidCallback onTap;

  const _AvatarEditor({
    required this.fullName,
    required this.avatarUrl,
    required this.isUploading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final initials = _extractInitials(fullName);

    return GestureDetector(
      onTap: isUploading ? null : onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 1.5.w),
            ),
            child: ClipOval(
              child: (avatarUrl?.isNotEmpty == true)
                  ? CachedNetworkImage(
                      imageUrl: avatarUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) =>
                          _AvatarFallback(initials: initials),
                      errorWidget: (_, _, _) =>
                          _AvatarFallback(initials: initials),
                    )
                  : _AvatarFallback(initials: initials),
            ),
          ),
          if (isUploading)
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SizedBox(
                width: 24.w,
                height: 24.h,
                child: CircularProgressIndicator(
                  color: AppColors.surface,
                  strokeWidth: 2.4.w,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _extractInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || (parts.length == 1 && parts.first.isEmpty)) {
      return 'U';
    }

    if (parts.length == 1) {
      final word = parts.first;
      if (word.length < 2) return word.toUpperCase();
      return word.substring(0, 2).toUpperCase();
    }

    final first = parts[0].isNotEmpty ? parts[0][0] : '';
    final second = parts[1].isNotEmpty ? parts[1][0] : '';
    final result = '$first$second'.trim();
    return result.isEmpty ? 'U' : result.toUpperCase();
  }
}

class _AvatarFallback extends StatelessWidget {
  final String initials;

  const _AvatarFallback({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceVariant,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 26.sp,
          fontWeight: FontWeight.w700,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        fontFamily: 'Cairo',
      ),
    );
  }
}
