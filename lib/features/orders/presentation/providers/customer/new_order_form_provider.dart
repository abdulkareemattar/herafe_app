import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:harafi/core/enums/service_type_enum.dart';

part 'new_order_form_provider.g.dart';

@riverpod
FormGroup newOrderForm(Ref ref) {
  final form = FormGroup({
    'service_type': FormControl<ServiceType>(validators: [Validators.required]),
    'title': FormControl<String>(
      validators: [Validators.required, Validators.minLength(4)],
    ),
    'description': FormControl<String>(
      validators: [
        Validators.required,
        Validators.minLength(10),
        Validators.maxLength(1000),
      ],
    ),
    'notes': FormControl<String>(validators: [Validators.maxLength(500)]),
  });

  ref.onDispose(() => form.dispose());

  return form;
}

