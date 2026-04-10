// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craftsman_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CraftsmanSummaryModel _$CraftsmanSummaryModelFromJson(
  Map<String, dynamic> json,
) => _CraftsmanSummaryModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  craftId: (json['craft_id'] as num?)?.toInt(),
  bio: json['bio'] as String?,
  priceStarts: json['price_starts'] as num?,
  yearsExp: (json['years_exp'] as num?)?.toInt(),
  isAvailable: json['is_available'] as bool? ?? true,
  avgRating: json['avg_rating'] as num? ?? 0.0,
  totalReviews: (json['total_reviews'] as num?)?.toInt() ?? 0,
  verificationStatus:
      $enumDecodeNullable(
        _$VerificationStatusEnumMap,
        json['verification_status'],
        unknownValue: VerificationStatus.unverified,
      ) ??
      VerificationStatus.unverified,
  createdAt: DateTime.parse(json['created_at'] as String),
  profileData: json['profiles'] as Map<String, dynamic>?,
  craftData: json['crafts'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$CraftsmanSummaryModelToJson(
  _CraftsmanSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'craft_id': instance.craftId,
  'bio': instance.bio,
  'price_starts': instance.priceStarts,
  'years_exp': instance.yearsExp,
  'is_available': instance.isAvailable,
  'avg_rating': instance.avgRating,
  'total_reviews': instance.totalReviews,
  'verification_status':
      _$VerificationStatusEnumMap[instance.verificationStatus]!,
  'created_at': instance.createdAt.toIso8601String(),
  'profiles': instance.profileData,
  'crafts': instance.craftData,
};

const _$VerificationStatusEnumMap = {
  VerificationStatus.unverified: 'unverified',
  VerificationStatus.pending: 'pending',
  VerificationStatus.verified: 'verified',
  VerificationStatus.rejected: 'rejected',
};
