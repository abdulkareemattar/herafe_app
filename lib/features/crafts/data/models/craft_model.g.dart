// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CraftModel _$CraftModelFromJson(Map<String, dynamic> json) => _CraftModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String?,
  iconUrl: json['icon_url'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$CraftModelToJson(_CraftModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'icon_url': instance.iconUrl,
      'created_at': instance.createdAt?.toIso8601String(),
    };
