// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  phone: json['phone'] as String,
  fullName: json['full_name'] as String?,
  avatarUrl: json['avatar_url'] as String?,
  role: UserRole.fromString(json['role'] as String?),
  isActive: json['is_active'] as bool? ?? true,
  hasCraftsmanProfile: json['hasCraftsmanProfile'] as bool? ?? false,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'full_name': instance.fullName,
      'avatar_url': instance.avatarUrl,
      'role': _roleToJson(instance.role),
      'is_active': instance.isActive,
      'hasCraftsmanProfile': instance.hasCraftsmanProfile,
    };
