// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) => _ReviewModel(
  id: json['id'] as String,
  craftsmanId: json['craftsman_id'] as String,
  customerId: json['customer_id'] as String,
  rating: json['rating'] as num,
  comment: json['comment'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  profiles: json['profiles'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$ReviewModelToJson(_ReviewModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'craftsman_id': instance.craftsmanId,
      'customer_id': instance.customerId,
      'rating': instance.rating,
      'comment': instance.comment,
      'created_at': instance.createdAt.toIso8601String(),
      'profiles': instance.profiles,
    };
