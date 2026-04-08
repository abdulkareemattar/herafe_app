enum UserRole {
  craftsman,
  customer,
  admin;

  static UserRole fromString(String? value) => UserRole.values.firstWhere(
    (e) => e.name == value?.toLowerCase(),
    orElse: () => UserRole.customer,
  );
}
