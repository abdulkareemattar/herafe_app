import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_review_form_provider.g.dart';

@riverpod
FormGroup addReviewForm(Ref ref) {
  final form = FormGroup({
    'rating': FormControl<double>(
      value: 5.0,
      validators: [
        Validators.required,
        Validators.min(1.0),
        Validators.max(5.0),
      ],
    ),
    'comment': FormControl<String>(
      validators: [
        Validators.required,
        Validators.minLength(5),
        Validators.maxLength(500),
      ],
    ),
  });

  ref.onDispose(() => form.dispose());

  return form;
}
