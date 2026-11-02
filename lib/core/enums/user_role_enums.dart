import 'package:freezed_annotation/freezed_annotation.dart';

enum UserRole {
  @JsonValue('customer')
  customer,
  @JsonValue('craftsman')
  craftsman,
  @JsonValue('admin')
  admin;

  static UserRole fromString(String? value) => UserRole.values.firstWhere(
    (e) => e.name == value?.toLowerCase(),
    orElse: () => UserRole.customer,
  );
}
