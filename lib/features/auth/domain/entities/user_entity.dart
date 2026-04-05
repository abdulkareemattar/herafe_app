import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

part 'user_entity.freezed.dart';

@freezed
sealed class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String phone,
    String? fullName,
    String? avatarUrl,
    required UserRole role,
    @Default(true) bool isActive,
  }) = _UserEntity;
}
