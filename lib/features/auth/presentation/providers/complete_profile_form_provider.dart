import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

import '../../../../core/utils/validators.dart';

part 'complete_profile_form_provider.g.dart';

@riverpod
FormGroup completeProfileForm(Ref ref) {
  final form = FormGroup({
    'role': FormControl<UserRole>(validators: [Validators.required]),
    'phone': FormControl<String>(
      validators: [Validators.required, AppValidators.syrianPhone],
    ),
    'city': FormControl<String>(validators: [Validators.required]),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
