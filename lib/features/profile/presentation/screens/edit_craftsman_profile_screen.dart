import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/crafts/presentation/providers/active_crafts_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_editor_provider.dart';
import 'package:harafi/features/profile/presentation/widgets/availability_switch.dart';
import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/app_dropdown_field.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';

class EditCraftsmanProfileScreen extends ConsumerStatefulWidget {
  const EditCraftsmanProfileScreen({super.key});

  @override
  ConsumerState<EditCraftsmanProfileScreen> createState() =>
      _EditCraftsmanProfileScreenState();
}

class _EditCraftsmanProfileScreenState
    extends ConsumerState<EditCraftsmanProfileScreen> {
  final FormGroup _form = FormGroup({
    'full_name': FormControl<String>(
      validators: [Validators.required, Validators.minLength(3)],
    ),
    'phone': FormControl<String>(),
    'whatsapp': FormControl<String>(
      validators: [Validators.delegate(_whatsappValidator)],
    ),
    'city': FormControl<String>(validators: [Validators.required]),
    'bio': FormControl<String>(validators: [Validators.maxLength(200)]),
    'craft_id': FormControl<int>(validators: [Validators.required]),
    'years_exp': FormControl<String>(validators: [Validators.required]),
    'price_starts': FormControl<String>(validators: [Validators.required]),
    'is_available': FormControl<bool>(value: true),
  });

  bool _didPatchInitialValues = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editorState = ref.watch(craftsmanProfileEditorProvider);
    final citiesState = ref.watch(citiesProvider);
    final craftsState = ref.watch(activeCraftsProvider);

    ref.listen(craftsmanProfileEditorProvider, (previous, next) {
      final previousData = previous?.asData?.value;
      final nextData = next.asData?.value;
      if (nextData == null) return;

      if (previousData?.message != nextData.message &&
          nextData.message != CraftsmanProfileEditorMessage.none) {
        final message = _resolveMessage(context, nextData.message);
        AppSnackBar.show(
          context: context,
          message: message,
          variant:
              nextData.message == CraftsmanProfileEditorMessage.unknownError
              ? AppSnackBarVariant.error
              : AppSnackBarVariant.success,
        );
      }

      if (previousData?.saveSuccess != true && nextData.saveSuccess) {
        Navigator.of(context).pop();
      }

      if (nextData.message != CraftsmanProfileEditorMessage.none ||
          nextData.saveSuccess) {
        ref.read(craftsmanProfileEditorProvider.notifier).clearSignals();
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
              'bio': editor.bio,
              'craft_id': editor.craftId,
              'years_exp': editor.yearsExp.toString(),
              'price_starts': editor.priceStarts == 0
                  ? ''
                  : editor.priceStarts.toStringAsFixed(0),
              'is_available': editor.isAvailable,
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
                  SizedBox(height: 16.h),
                  _FieldLabel(text: context.loc.nameLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'full_name',
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          context.loc.validationRequired,
                      ValidationMessage.minLength: (_) =>
                          context.loc.nameMinLengthError,
                    },
                    style: _fieldTextStyle,
                    decoration: InputDecoration(hintText: context.loc.nameHint),
                  ),
                  SizedBox(height: 14.h),
                  _FieldLabel(text: context.loc.phoneLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'phone',
                    readOnly: true,
                    style: _fieldReadOnlyStyle,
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
                  Text(context.loc.profilePhoneHint, style: _hintStyle),
                  SizedBox(height: 14.h),
                  _FieldLabel(text: context.loc.profileWhatsappLabel),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'whatsapp',
                    keyboardType: TextInputType.phone,
                    validationMessages: {
                      'invalidWhatsapp': (_) =>
                          context.loc.profileInvalidWhatsapp,
                    },
                    style: _fieldTextStyle,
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
                  Text(context.loc.profileWhatsappHint, style: _hintStyle),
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
                  SizedBox(height: 20.h),
                  _SectionTitle(text: context.loc.profileCraftInfoTitle),
                  SizedBox(height: 10.h),
                  _FieldLabel(text: context.loc.bio),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'bio',
                    maxLines: 4,
                    validationMessages: {
                      ValidationMessage.maxLength: (_) =>
                          context.loc.profileBioMax,
                    },
                    style: _fieldTextStyle,
                    decoration: InputDecoration(hintText: context.loc.bioHint),
                  ),
                  SizedBox(height: 4.h),
                  ReactiveValueListenableBuilder<String>(
                    formControlName: 'bio',
                    builder: (_, control, _) {
                      final count = (control.value ?? '').length;
                      return Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text('$count/200', style: _hintStyle),
                      );
                    },
                  ),
                  SizedBox(height: 12.h),
                  craftsState.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (_, _) => _buildCraftFallbackField(context),
                    data: (crafts) => AppDropdownField<int>(
                      formControlName: 'craft_id',
                      label: context.loc.selectCraft,
                      items: crafts
                          .map(
                            (craft) => DropdownMenuItem<int>(
                              value: craft.id,
                              child: Text(craft.name),
                            ),
                          )
                          .toList(),
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            context.loc.profileCraftRequired,
                      },
                    ),
                  ),
                  SizedBox(height: 12.h),
                  _FieldLabel(text: context.loc.yearsOfExperience),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'years_exp',
                    keyboardType: TextInputType.number,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          context.loc.validationRequired,
                    },
                    style: _fieldTextStyle,
                    decoration: InputDecoration(
                      hintText: '10',
                      suffixText: context.loc.profileYearsSuffix,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  _FieldLabel(text: context.loc.priceStartsFrom),
                  SizedBox(height: 8.h),
                  ReactiveTextField<String>(
                    formControlName: 'price_starts',
                    keyboardType: TextInputType.number,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          context.loc.validationRequired,
                    },
                    style: _fieldTextStyle,
                    decoration: InputDecoration(
                      hintText: '5000',
                      suffixText: context.loc.riyal,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  _SectionTitle(
                    text: context.loc.profileAvailabilitySectionTitle,
                  ),
                  SizedBox(height: 8.h),
                  ReactiveValueListenableBuilder<bool>(
                    formControlName: 'is_available',
                    builder: (_, control, _) {
                      final isAvailable = control.value ?? true;

                      return AvailabilitySwitch(
                        isAvailable: isAvailable,
                        isLoading: false,
                        availableText: context.loc.profileAvailabilityAvailable,
                        unavailableText:
                            context.loc.profileAvailabilityUnavailable,
                        availableHint:
                            context.loc.profileAvailabilityHintAvailable,
                        unavailableHint:
                            context.loc.profileAvailabilityHintUnavailable,
                        onChanged: (value) => control.value = value,
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  TextStyle get _fieldTextStyle => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    fontFamily: 'Cairo',
  );

  TextStyle get _fieldReadOnlyStyle => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    fontFamily: 'Cairo',
  );

  TextStyle get _hintStyle => TextStyle(
    color: AppColors.textHint,
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    fontFamily: 'Cairo',
  );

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
          style: _fieldTextStyle,
          decoration: InputDecoration(hintText: context.loc.cityHint),
        ),
      ],
    );
  }

  Widget _buildCraftFallbackField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(text: context.loc.selectCraft),
        SizedBox(height: 8.h),
        ReactiveTextField<int>(
          formControlName: 'craft_id',
          validationMessages: {
            ValidationMessage.required: (_) => context.loc.profileCraftRequired,
          },
          decoration: InputDecoration(hintText: context.loc.selectCraft),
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
        .read(craftsmanProfileEditorProvider.notifier)
        .pickAndUploadAvatar(selectedSource);
  }

  void _submit(CraftsmanProfileEditorState editor) {
    _form.markAllAsTouched();
    if (!_form.valid) return;

    final fullName = _form.control('full_name').value?.toString() ?? '';
    final whatsapp = _form.control('whatsapp').value?.toString() ?? '';
    final city = _form.control('city').value?.toString() ?? '';
    final bio = _form.control('bio').value?.toString() ?? '';
    final craftId = _form.control('craft_id').value as int?;
    final yearsExp =
        int.tryParse(_form.control('years_exp').value?.toString() ?? '') ?? 0;
    final priceStarts =
        double.tryParse(
          _form.control('price_starts').value?.toString() ?? '',
        ) ??
        0;
    final isAvailable = _form.control('is_available').value as bool? ?? true;

    ref
        .read(craftsmanProfileEditorProvider.notifier)
        .saveProfile(
          fullName: fullName,
          whatsapp: whatsapp,
          city: city,
          bio: bio,
          craftId: craftId,
          yearsExp: yearsExp,
          priceStarts: priceStarts,
          isAvailable: isAvailable,
        );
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
    CraftsmanProfileEditorMessage message,
  ) {
    switch (message) {
      case CraftsmanProfileEditorMessage.invalidName:
        return context.loc.nameMinLengthError;
      case CraftsmanProfileEditorMessage.invalidWhatsapp:
        return context.loc.profileInvalidWhatsapp;
      case CraftsmanProfileEditorMessage.cityRequired:
        return context.loc.validationRequired;
      case CraftsmanProfileEditorMessage.craftRequired:
        return context.loc.profileCraftRequired;
      case CraftsmanProfileEditorMessage.yearsInvalid:
        return context.loc.profileYearsInvalid;
      case CraftsmanProfileEditorMessage.priceInvalid:
        return context.loc.profilePriceInvalid;
      case CraftsmanProfileEditorMessage.bioTooLong:
        return context.loc.profileBioMax;
      case CraftsmanProfileEditorMessage.avatarUpdated:
        return context.loc.profileAvatarUpdated;
      case CraftsmanProfileEditorMessage.profileSaved:
        return context.loc.profileSavedSuccessfully;
      case CraftsmanProfileEditorMessage.unknownError:
        return context.loc.errorLoadingData;
      case CraftsmanProfileEditorMessage.none:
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

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
        fontFamily: 'Cairo',
      ),
    );
  }
}
