// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:harafi/core/enums/user_role_enums.dart';
import 'package:harafi/features/auth/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'role', fromJson: _roleFromJson, toJson: _roleToJson) required UserRole role,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  /// Map DTO to Domain Entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      phone: phone,
      fullName: fullName,
      avatarUrl: avatarUrl,
      role: role,
      isActive: isActive,
    );
  }
}

/// Helper for mapping Database strings to ENUM
UserRole _roleFromJson(String value) {
  switch (value.toLowerCase()) {
    case 'craftsman':
      return UserRole.craftsman;
    case 'admin':
      return UserRole.admin;
    default:
      return UserRole.customer;
  }
}

String _roleToJson(UserRole role) {
  return role.name.toLowerCase();
}
