// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortfolioItemModel _$PortfolioItemModelFromJson(Map<String, dynamic> json) =>
    _PortfolioItemModel(
      id: json['id'] as String,
      craftsmanId: json['craftsman_id'] as String,
      title: json['title'] as String?,
      imageUrl: json['image_url'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$PortfolioItemModelToJson(_PortfolioItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'craftsman_id': instance.craftsmanId,
      'title': instance.title,
      'image_url': instance.imageUrl,
      'description': instance.description,
      'created_at': instance.createdAt.toIso8601String(),
    };
