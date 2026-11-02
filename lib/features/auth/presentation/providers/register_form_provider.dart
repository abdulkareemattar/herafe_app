import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/validators.dart';

part 'register_form_provider.g.dart';

@riverpod
FormGroup registerForm(Ref ref) {
  final form = FormGroup({
    'name': FormControl<String>(
      validators: [Validators.required, Validators.minLength(3)],
    ),
    'phone': FormControl<String>(
      validators: [Validators.required, AppValidators.syrianPhone],
    ),
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    'password': FormControl<String>(
      validators: [Validators.required, AppValidators.strongPassword],
    ),
    'city': FormControl<String>(validators: [Validators.required]),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
