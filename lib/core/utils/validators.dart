import 'package:reactive_forms/reactive_forms.dart';

class AppValidators {
  static Validator<dynamic> get syrianPhone {
    return _SyrianPhoneValidator();
  }

  static Validator<dynamic> get strongPassword {
    return _StrongPasswordValidator();
  }
}

class _SyrianPhoneValidator extends Validator<dynamic> {
  @override
  Map<String, dynamic>? validate(AbstractControl<dynamic> control) {
    final value = control.value as String?;
    if (value == null || value.isEmpty) return null;

    final RegExp regex = RegExp(r'^09\d{8}$');
    return regex.hasMatch(value) ? null : {'invalidPhone': true};
  }
}

class _StrongPasswordValidator extends Validator<dynamic> {
  @override
  Map<String, dynamic>? validate(AbstractControl<dynamic> control) {
    final value = control.value as String?;
    if (value == null || value.isEmpty) return null;

    final bool hasUppercase = value.contains(RegExp(r'[A-Z]'));
    final bool hasDigits = value.contains(RegExp(r'[0-9]'));
    final bool hasSpecialCharacters = value.contains(
      RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
    );

    final bool isValid = hasUppercase && hasDigits && hasSpecialCharacters;

    return isValid ? null : {'weakPassword': true};
  }
}
