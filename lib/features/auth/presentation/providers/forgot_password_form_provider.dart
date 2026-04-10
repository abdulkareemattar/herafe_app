import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forgot_password_form_provider.g.dart';

@riverpod
FormGroup forgotPasswordForm(Ref ref) {
  final form = FormGroup({
    'email': FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
