import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/validators.dart';

part 'complete_profile_form_provider.g.dart';

@riverpod
FormGroup completeProfileForm(Ref ref) {
  final form = FormGroup({
    'phone': FormControl<String>(
      validators: [
        Validators.required,
        AppValidators.syrianPhone,
      ],
    ),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
