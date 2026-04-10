import 'dart:io';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'finish_craftsman_form_provider.g.dart';

@riverpod
FormGroup finishCraftsmanForm(Ref ref) {
  final form = FormGroup({
    'city': FormControl<String>(validators: [Validators.required]),
    'craft_id': FormControl<int>(validators: [Validators.required]),
    'years_of_experience': FormControl<String>(
      validators: [
        Validators.required,
        Validators.pattern(RegExp(r'^[0-9]+$')),
      ],
    ),
    'price_starts': FormControl<String>(
      validators: [
        Validators.required,
        Validators.pattern(RegExp(r'^[0-9]+(\.[0-9]+)?$')),
      ],
    ),
    'bio': FormControl<String>(
      validators: [
        Validators.required,
        Validators.minLength(10),
        Validators.maxLength(500),
      ],
    ),
    'portfolio_images': FormControl<List<File>>(value: []),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
